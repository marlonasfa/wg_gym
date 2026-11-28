import 'package:flutter/foundation.dart';
import '../models/equipo.dart';
import '../models/rutina.dart';
import '../models/usuario.dart';
import '../repositories/gym_repository.dart';

class RutinasViewModel extends ChangeNotifier {
  final GymRepository _repo;
  RutinasViewModel(this._repo);

  Objetivo get objetivo => _repo.usuarioActual.objetivo;

  Rutina get rutinaActual => _repo.rutinaPorObjetivo(objetivo);

  Equipo? equipo(String id) => _repo.equipoPorId(id);

  void seleccionarObjetivo(Objetivo o) {
    _repo.cambiarObjetivo(o);
    notifyListeners();
  }
}