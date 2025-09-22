import 'package:cloud_firestore/cloud_firestore.dart';

class Cita {
  final String id;
  final String paciente;
  final String motivo;
  final String fecha;
  final Timestamp? creadoEn;

  Cita({
    required this.id,
    required this.paciente,
    required this.motivo,
    required this.fecha,
    this.creadoEn,
  });

  factory Cita.fromMap(String id, Map<String, dynamic> data) {
    return Cita(
      id: id,
      paciente: data['paciente'] ?? '',
      motivo: data['motivo'] ?? '',
      fecha: data['fecha'] ?? '',
      creadoEn: data['creadoEn'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'paciente': paciente,
      'motivo': motivo,
      'fecha': fecha,
    };
  }
}