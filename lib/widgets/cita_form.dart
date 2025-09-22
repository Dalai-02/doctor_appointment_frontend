import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_appointment_frontend/services/firestore_service.dart';
import 'package:doctor_appointment_frontend/models/cita.dart';

class CitaForm extends StatefulWidget {
  final Cita? cita;
  const CitaForm({super.key, this.cita});

  @override
  State<CitaForm> createState() => _CitaFormState();
}

class _CitaFormState extends State<CitaForm> {
  final _pacienteCtrl = TextEditingController();
  final _motivoCtrl = TextEditingController();
  final _fechaCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.cita != null) {
      _pacienteCtrl.text = widget.cita!.paciente;
      _motivoCtrl.text = widget.cita!.motivo;
      _fechaCtrl.text = widget.cita!.fecha;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.cita == null ? "Registrar cita" : "Editar cita"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _pacienteCtrl, decoration: const InputDecoration(labelText: "Paciente")),
            TextField(controller: _motivoCtrl, decoration: const InputDecoration(labelText: "Motivo")),
            TextField(controller: _fechaCtrl, decoration: const InputDecoration(labelText: "Fecha (YYYY-MM-DD)")),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(
          onPressed: () async {
            if (_pacienteCtrl.text.isNotEmpty &&
                _motivoCtrl.text.isNotEmpty &&
                _fechaCtrl.text.isNotEmpty) {
              // Ahora el mapa puede contener diferentes tipos de datos
              final Map<String, dynamic> citaData = {
                'paciente': _pacienteCtrl.text,
                'motivo': _motivoCtrl.text,
                'fecha': _fechaCtrl.text,
              };

              if (widget.cita == null) {
                citaData['creadoEn'] = FieldValue.serverTimestamp();
                await FirestoreService().addCita(citaData);
              } else {
                await FirestoreService().updateCita(widget.cita!.id, citaData);
              }

              Navigator.pop(context);
            }
          },
          child: Text(widget.cita == null ? "Guardar" : "Actualizar"),
        ),
      ],
    );
  }
}