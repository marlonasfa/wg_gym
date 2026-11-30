import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/reserva.dart';

class ReservasService {
  final _col = FirebaseFirestore.instance.collection('reservas');

  Stream<List<Reserva>> escuchar() {
    return _col.snapshots().map(
          (s) => s.docs.map((d) => Reserva.fromDoc(d)).toList(),
    );
  }

  Future<void> crear(Reserva r) => _col.add(r.toMap());

  Future<void> actualizar(String id, Map<String, dynamic> datos) =>
      _col.doc(id).update(datos);

  Future<void> eliminar(String id) => _col.doc(id).delete();
}