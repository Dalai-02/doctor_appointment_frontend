import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_appointment_frontend/models/cita.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Cita>> getCitas() {
    return _db.collection('citas_prueba')
        .orderBy('fecha', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Cita.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> addCita(Map<String, dynamic> citaData) {
    return _db.collection('citas_prueba').add(citaData);
  }

  Future<void> updateCita(String id, Map<String, dynamic> newData) {
    return _db.collection('citas_prueba').doc(id).update(newData);
  }

  Future<void> deleteCita(String id) {
    return _db.collection('citas_prueba').doc(id).delete();
  }
}