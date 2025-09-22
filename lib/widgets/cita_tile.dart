import 'package:flutter/material.dart';
import 'package:doctor_appointment_frontend/models/cita.dart';
import 'package:doctor_appointment_frontend/services/firestore_service.dart';
import 'package:doctor_appointment_frontend/widgets/cita_form.dart';


class CitaTile extends StatelessWidget {
  final Cita cita;
  const CitaTile({super.key, required this.cita});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => CitaForm(cita: cita),
          );
        },
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFB0E0E6),
          child: Icon(Icons.medication, color: Colors.white),
        ),
        title: Text(
          "Paciente: ${cita.paciente}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Motivo: ${cita.motivo}\nFecha: ${cita.fecha}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () async {
            final confirm = await showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Eliminar cita"),
                content: const Text("¿Estás seguro de que quieres eliminar esta cita?"),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancelar")),
                  TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Eliminar")),
                ],
              ),
            );
            if (confirm == true) {
              await FirestoreService().deleteCita(cita.id);
            }
          },
        ),
      ),
    );
  }
}