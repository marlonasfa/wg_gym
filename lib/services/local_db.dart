import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/reserva.dart';

/// Caché local de reservas. Solo activa en Android/iOS; en Web no hace nada.
class LocalDb {
  Database? _db;

  bool get disponible => !kIsWeb;

  Future<Database?> _abrir() async {
    if (!disponible) return null;
    if (_db != null) return _db;
    final ruta = p.join(await getDatabasesPath(), 'wg_gym.db');
    _db = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, _) => db.execute('''
        CREATE TABLE reservas (
          id TEXT PRIMARY KEY,
          usuarioId TEXT NOT NULL,
          equipoId TEXT NOT NULL,
          fecha INTEGER NOT NULL,
          horaInicio INTEGER NOT NULL,
          duracionMin INTEGER NOT NULL
        )
      '''),
    );
    return _db;
  }

  /// Reemplaza todo el contenido con la lista sincronizada desde Firestore.
  Future<void> guardarTodas(List<Reserva> lista) async {
    try {
      final db = await _abrir();
      if (db == null) return;
      final batch = db.batch();
      batch.delete('reservas');
      for (final r in lista) {
        batch.insert('reservas', {
          'id': r.id,
          'usuarioId': r.usuarioId,
          'equipoId': r.equipoId,
          'fecha': r.fecha.millisecondsSinceEpoch,
          'horaInicio': r.horaInicio,
          'duracionMin': r.duracionMin,
        });
      }
      await batch.commit(noResult: true);
    } catch (e) {
      debugPrint('Error guardando caché local: $e');
    }
  }

  Future<List<Reserva>> leerTodas() async {
    try {
      final db = await _abrir();
      if (db == null) return [];
      final filas = await db.query('reservas');
      return filas
          .map((m) => Reserva(
        id: m['id'] as String,
        usuarioId: m['usuarioId'] as String,
        equipoId: m['equipoId'] as String,
        fecha: DateTime.fromMillisecondsSinceEpoch(m['fecha'] as int),
        horaInicio: m['horaInicio'] as int,
        duracionMin: m['duracionMin'] as int,
      ))
          .toList();
    } catch (e) {
      debugPrint('Error leyendo caché local: $e');
      return [];
    }
  }
}