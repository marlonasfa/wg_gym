import 'equipo.dart';

class Ejercicio {
  final String id;
  final String nombre;
  final GrupoMuscular grupo;
  final String equipoId;
  final int series;
  final int repeticiones;

  const Ejercicio({
    required this.id,
    required this.nombre,
    required this.grupo,
    required this.equipoId,
    this.series = 3,
    this.repeticiones = 12,
  });
}