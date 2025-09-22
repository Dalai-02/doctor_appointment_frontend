import 'package:flutter/material.dart';
import 'package:doctor_appointment_frontend/services/firestore_service.dart';
import 'package:doctor_appointment_frontend/widgets/cita_form.dart';
import 'package:doctor_appointment_frontend/widgets/cita_tile.dart';
import 'package:doctor_appointment_frontend/models/cita.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text("Citas médicas")),
      body: StreamBuilder<List<Cita>>(
        stream: service.getCitas(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final citas = snapshot.data!;
          if (citas.isEmpty) {
            return const Center(child: Text("No hay citas registradas"));
          }
          return ListView.builder(
            itemCount: citas.length,
            itemBuilder: (context, index) => CitaTile(cita: citas[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const CitaForm(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}