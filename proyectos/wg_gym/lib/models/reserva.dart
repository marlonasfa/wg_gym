import 'package:cloud_firestore/cloud_firestore.dart';

class Reserva {
  final String id;
  final String usuarioId;
  final String equipoId;
  final DateTime fecha;
  final int horaInicio;
  final int duracionMin;

  const Reserva({
    required this.id,
    required this.usuarioId,
    required this.equipoId,
    required this.fecha,
    required this.horaInicio,
    this.duracionMin = 60,
  });

  Map<String, dynamic> toMap() => {
    'usuarioId': usuarioId,
    'equipoId': equipoId,
    'fecha': Timestamp.fromDate(fecha),
    'horaInicio': horaInicio,
    'duracionMin': duracionMin,
  };

  factory Reserva.fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data()!;
    return Reserva(
      id: d.id,
      usuarioId: m['usuarioId'] as String,
      equipoId: m['equipoId'] as String,
      fecha: (m['fecha'] as Timestamp).toDate(),
      horaInicio: m['horaInicio'] as int,
      duracionMin: (m['duracionMin'] ?? 60) as int,
    );
  }
}