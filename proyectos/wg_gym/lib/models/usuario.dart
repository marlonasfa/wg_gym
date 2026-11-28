enum Rol { cliente, administrador }

enum Objetivo { masaMuscular, definicion, fuerza, resistencia }

extension ObjetivoX on Objetivo {
  String get nombre {
    switch (this) {
      case Objetivo.masaMuscular:
        return 'Masa muscular';
      case Objetivo.definicion:
        return 'Definición';
      case Objetivo.fuerza:
        return 'Fuerza';
      case Objetivo.resistencia:
        return 'Resistencia';
    }
  }
}

class Usuario {
  final String id;
  final String nombre;
  final String correo;
  final Rol rol;
  final Objetivo objetivo;

  const Usuario({
    required this.id,
    required this.nombre,
    required this.correo,
    this.rol = Rol.cliente,
    this.objetivo = Objetivo.masaMuscular,
  });
}