import '../models/ejercicio.dart';
import '../models/equipo.dart';
import '../models/rutina.dart';
import '../models/usuario.dart';

class GymRepository {
  Usuario usuarioActual = const Usuario(
    id: 'u1',
    nombre: 'Cliente Demo',
    correo: 'cliente@worldgym.com',
    objetivo: Objetivo.masaMuscular,
  );

  final List<Equipo> _equipos = const [
    Equipo(id: 'e1', nombre: 'Press de banca', grupo: GrupoMuscular.pecho, cantidad: 3),
    Equipo(id: 'e2', nombre: 'Máquina de pecho guiada', grupo: GrupoMuscular.pecho, cantidad: 2),
    Equipo(id: 'e3', nombre: 'Remo con polea', grupo: GrupoMuscular.espalda, cantidad: 2),
    Equipo(id: 'e4', nombre: 'Jalón al pecho', grupo: GrupoMuscular.espalda, cantidad: 2),
    Equipo(id: 'e5', nombre: 'Prensa de piernas', grupo: GrupoMuscular.piernas, cantidad: 2),
    Equipo(id: 'e6', nombre: 'Mancuernas', grupo: GrupoMuscular.brazos, cantidad: 10),
    Equipo(id: 'e7', nombre: 'Polea ajustable', grupo: GrupoMuscular.hombros, cantidad: 2),
    Equipo(id: 'e8', nombre: 'Trotadora', grupo: GrupoMuscular.cardio, cantidad: 4),
  ];

  final List<Rutina> _rutinas = const [
    Rutina(
      id: 'ru1',
      nombre: 'Hipertrofia Full Body',
      objetivo: Objetivo.masaMuscular,
      ejercicios: [
        Ejercicio(id: 'x1', nombre: 'Press de banca', grupo: GrupoMuscular.pecho, equipoId: 'e1', series: 4, repeticiones: 10),
        Ejercicio(id: 'x2', nombre: 'Jalón al pecho', grupo: GrupoMuscular.espalda, equipoId: 'e4', series: 4, repeticiones: 10),
        Ejercicio(id: 'x3', nombre: 'Prensa de piernas', grupo: GrupoMuscular.piernas, equipoId: 'e5', series: 4, repeticiones: 12),
        Ejercicio(id: 'x4', nombre: 'Curl con mancuernas', grupo: GrupoMuscular.brazos, equipoId: 'e6', series: 3, repeticiones: 12),
      ],
    ),
    Rutina(
      id: 'ru2',
      nombre: 'Definición y Quema',
      objetivo: Objetivo.definicion,
      ejercicios: [
        Ejercicio(id: 'x5', nombre: 'Trotadora (intervalos)', grupo: GrupoMuscular.cardio, equipoId: 'e8', series: 5, repeticiones: 3),
        Ejercicio(id: 'x6', nombre: 'Remo con polea', grupo: GrupoMuscular.espalda, equipoId: 'e3', series: 3, repeticiones: 15),
        Ejercicio(id: 'x7', nombre: 'Máquina de pecho guiada', grupo: GrupoMuscular.pecho, equipoId: 'e2', series: 3, repeticiones: 15),
        Ejercicio(id: 'x8', nombre: 'Elevaciones laterales', grupo: GrupoMuscular.hombros, equipoId: 'e7', series: 3, repeticiones: 15),
      ],
    ),
    Rutina(
      id: 'ru3',
      nombre: 'Fuerza Máxima',
      objetivo: Objetivo.fuerza,
      ejercicios: [
        Ejercicio(id: 'x9', nombre: 'Press de banca pesado', grupo: GrupoMuscular.pecho, equipoId: 'e1', series: 5, repeticiones: 5),
        Ejercicio(id: 'x10', nombre: 'Prensa de piernas pesada', grupo: GrupoMuscular.piernas, equipoId: 'e5', series: 5, repeticiones: 5),
        Ejercicio(id: 'x11', nombre: 'Remo con polea', grupo: GrupoMuscular.espalda, equipoId: 'e3', series: 5, repeticiones: 5),
      ],
    ),
    Rutina(
      id: 'ru4',
      nombre: 'Resistencia Cardio',
      objetivo: Objetivo.resistencia,
      ejercicios: [
        Ejercicio(id: 'x12', nombre: 'Trotadora', grupo: GrupoMuscular.cardio, equipoId: 'e8', series: 3, repeticiones: 10),
        Ejercicio(id: 'x13', nombre: 'Polea ajustable (circuito)', grupo: GrupoMuscular.core, equipoId: 'e7', series: 4, repeticiones: 20),
        Ejercicio(id: 'x14', nombre: 'Mancuernas ligeras', grupo: GrupoMuscular.brazos, equipoId: 'e6', series: 4, repeticiones: 20),
      ],
    ),
  ];

  List<Equipo> obtenerEquipos() => List.unmodifiable(_equipos);

  Equipo? equipoPorId(String id) {
    for (final e in _equipos) {
      if (e.id == id) return e;
    }
    return null;
  }

  Rutina rutinaPorObjetivo(Objetivo o) =>
      _rutinas.firstWhere((r) => r.objetivo == o);

  List<Rutina> obtenerRutinas() => List.unmodifiable(_rutinas);

  void cambiarObjetivo(Objetivo o) {
    usuarioActual = Usuario(
      id: usuarioActual.id,
      nombre: usuarioActual.nombre,
      correo: usuarioActual.correo,
      rol: usuarioActual.rol,
      objetivo: o,
    );
  }
}