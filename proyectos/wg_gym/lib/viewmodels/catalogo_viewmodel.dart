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

  List<EjercicioApi> get ejercicios {
    if (_filtro.isEmpty) return _todos;
    final f = _filtro.toLowerCase();
    return _todos.where((e) => e.nombre.toLowerCase().contains(f)).toList();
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