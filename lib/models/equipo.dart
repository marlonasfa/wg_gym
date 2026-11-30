enum GrupoMuscular { pecho, espalda, piernas, hombros, brazos, core, cardio }

extension GrupoMuscularX on GrupoMuscular {
  String get nombre {
    switch (this) {
      case GrupoMuscular.pecho:
        return 'Pecho';
      case GrupoMuscular.espalda:
        return 'Espalda';
      case GrupoMuscular.piernas:
        return 'Piernas';
      case GrupoMuscular.hombros:
        return 'Hombros';
      case GrupoMuscular.brazos:
        return 'Brazos';
      case GrupoMuscular.core:
        return 'Core';
      case GrupoMuscular.cardio:
        return 'Cardio';
    }
  }
}

class Equipo {
  final String id;
  final String nombre;
  final GrupoMuscular grupo;
  final int cantidad;

  const Equipo({
    required this.id,
    required this.nombre,
    required this.grupo,
    this.cantidad = 1,
  });
}