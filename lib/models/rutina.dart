import 'ejercicio.dart';
import 'usuario.dart';

class Rutina {
  final String id;
  final String nombre;
  final Objetivo objetivo;
  final List<Ejercicio> ejercicios;

  const Rutina({
    required this.id,
    required this.nombre,
    required this.objetivo,
    required this.ejercicios,
  });
}