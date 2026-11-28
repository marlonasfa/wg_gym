import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/equipo.dart';
import '../models/reserva.dart';
import '../repositories/gym_repository.dart';
import '../services/local_db.dart';
import '../services/notificaciones_service.dart';
import '../services/reservas_service.dart';

enum TipoError { sinCupos, yaTiene, guardar, actualizar, cancelar, cargar }

class ErrorReserva {
  final TipoError tipo;
  final String equipo;
  final int hora;
  final String detalle;

  const ErrorReserva(
      this.tipo, {
        this.equipo = '',
        this.hora = 0,
        this.detalle = '',
      });
}

class ReservasViewModel extends ChangeNotifier {
  final GymRepository _repo;
  final ReservasService _service;
  final LocalDb _local;
  final NotificacionesService _notif;
  StreamSubscription<List<Reserva>>? _sub;

  List<Reserva> _todas = [];
  bool cargando = true;
  bool sinConexion = false;
  ErrorReserva? error;

  ReservasViewModel(this._repo, this._service, this._local, this._notif) {
    _cargarLocal();
    _sub = _service.escuchar().listen(
          (lista) {
        _todas = lista;
        cargando = false;
        error = null;
        sinConexion = false;
        notifyListeners();
        _local.guardarTodas(lista);
        _notif.sincronizar(
          misReservas,
              (id) => _repo.equipoPorId(id)?.nombre ?? '',
        );
      },
      onError: (e) {
        debugPrint('Error al escuchar reservas: $e');
        cargando = false;
        sinConexion = true;
        if (_todas.isEmpty) {
          error = ErrorReserva(TipoError.cargar, detalle: '$e');
        }
        notifyListeners();
      },
    );
  }

  Future<void> _cargarLocal() async {
    final guardadas = await _local.leerTodas();
    if (guardadas.isNotEmpty && _todas.isEmpty) {
      _todas = guardadas;
      cargando = false;
      notifyListeners();
    }
  }

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  List<Equipo> get equipos => _repo.obtenerEquipos();

  List<Reserva> get misReservas {
    final lista = _todas.where((r) => r.usuarioId == _uid).toList();
    lista.sort((a, b) {
      final c = a.fecha.compareTo(b.fecha);
      return c != 0 ? c : a.horaInicio.compareTo(b.horaInicio);
    });
    return lista;
  }

  Equipo? equipo(String id) => _repo.equipoPorId(id);

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  int cuposDisponibles(Equipo e, DateTime fecha, int hora,
      {String? ignorarId}) {
    final ocupados = _todas.where((r) =>
    r.id != ignorarId &&
        r.equipoId == e.id &&
        r.horaInicio == hora &&
        _mismoDia(r.fecha, fecha));
    return e.cantidad - ocupados.length;
  }

  ErrorReserva? _validar(Equipo e, DateTime fecha, int hora,
      {String? ignorarId}) {
    if (cuposDisponibles(e, fecha, hora, ignorarId: ignorarId) <= 0) {
      return ErrorReserva(TipoError.sinCupos, equipo: e.nombre, hora: hora);
    }
    final yaTiene = misReservas.any((r) =>
    r.id != ignorarId &&
        r.horaInicio == hora &&
        _mismoDia(r.fecha, fecha));
    if (yaTiene) return ErrorReserva(TipoError.yaTiene, hora: hora);
    return null;
  }

  Future<bool> reservar({
    required Equipo equipo,
    required DateTime fecha,
    required int hora,
  }) async {
    final msg = _validar(equipo, fecha, hora);
    if (msg != null) {
      error = msg;
      notifyListeners();
      return false;
    }
    try {
      await _service.crear(Reserva(
        id: '',
        usuarioId: _uid,
        equipoId: equipo.id,
        fecha: DateTime(fecha.year, fecha.month, fecha.day),
        horaInicio: hora,
      ));
      error = null;
      return true;
    } catch (e) {
      debugPrint('Error al reservar: $e');
      error = ErrorReserva(TipoError.guardar, detalle: '$e');
      notifyListeners();
      return false;
    }
  }

  Future<bool> editar({
    required Reserva original,
    required Equipo equipo,
    required DateTime fecha,
    required int hora,
  }) async {
    final msg = _validar(equipo, fecha, hora, ignorarId: original.id);
    if (msg != null) {
      error = msg;
      notifyListeners();
      return false;
    }
    try {
      await _service.actualizar(original.id, {
        'equipoId': equipo.id,
        'fecha':
        Timestamp.fromDate(DateTime(fecha.year, fecha.month, fecha.day)),
        'horaInicio': hora,
      });
      error = null;
      return true;
    } catch (e) {
      debugPrint('Error al editar: $e');
      error = ErrorReserva(TipoError.actualizar, detalle: '$e');
      notifyListeners();
      return false;
    }
  }

  Future<void> cancelar(String id) async {
    try {
      await _service.eliminar(id);
    } catch (e) {
      debugPrint('Error al cancelar: $e');
      error = ErrorReserva(TipoError.cancelar, detalle: '$e');
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}