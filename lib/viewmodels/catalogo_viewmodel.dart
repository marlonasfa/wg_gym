import 'package:flutter/foundation.dart';
import '../models/ejercicio_api.dart';
import '../services/wger_service.dart';

class CatalogoViewModel extends ChangeNotifier {
  final WgerService _service;

  List<EjercicioApi> _todos = [];
  String _filtro = '';
  bool cargando = false;
  bool hayError = false;

  CatalogoViewModel(this._service) {
    cargar();
  }

  /// Ejercicios disponibles en el idioma pedido, con fotos primero.
  List<EjercicioApi> ejerciciosPara(String lang) {
    final f = _filtro.toLowerCase();
    final lista = _todos
        .where((e) =>
    e.tieneIdioma(lang) &&
        (f.isEmpty || e.nombre(lang).toLowerCase().contains(f)))
        .toList();
    lista.sort((a, b) {
      final sa = a.imagenes.isEmpty ? 1 : 0;
      final sb = b.imagenes.isEmpty ? 1 : 0;
      if (sa != sb) return sa.compareTo(sb);
      return a
          .nombre(lang)
          .toLowerCase()
          .compareTo(b.nombre(lang).toLowerCase());
    });
    return lista;
  }

  Future<void> cargar() async {
    cargando = true;
    hayError = false;
    notifyListeners();
    try {
      _todos = await _service.obtenerEjercicios();
    } catch (e) {
      debugPrint('Error wger: $e');
      hayError = true;
      _todos = [];
    }
    cargando = false;
    notifyListeners();
  }

  void filtrar(String texto) {
    _filtro = texto.trim();
    notifyListeners();
  }
}