import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
 
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // usa tu firebase
  );
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomepage(),
    );
  }
}
 
class MyHomepage extends StatelessWidget {
  const MyHomepage({super.key});
 
  Future<void> _guardarCitasDemo(BuildContext context) async {
    // Lista de citas
    final List<Map<String, dynamic>> citas = [
      {
        'paciente': 'Patricio Estrella',
        'motivo': 'Revisión general',
        'fecha': '2025-09-30',
      },
      {
        'paciente': 'Jessica Chim',
        'motivo': 'Chequeo dental',
        'fecha': '2025-10-02',
      },
      {
        'paciente': 'Perez Pérez',
        'motivo': 'Examen de la vista',
        'fecha': '2025-10-05',
      },
      {
        'paciente': 'Ana Laura',
        'motivo': 'Control de presión',
        'fecha': '2025-10-07',
      },
      {
        'paciente': 'Vicente Hernández',
        'motivo': 'Dolor de espalda baja',
        'fecha': '2025-10-09',
      },
      {
        'paciente': 'María Antonieta',
        'motivo': 'Vacunación COVID',
        'fecha': '2025-10-12',
      },
      {
        'paciente': 'José José',
        'motivo': 'Consulta cardiología',
        'fecha': '2025-10-15',
      },
      {
        'paciente': 'Dual Torres',
        'motivo': 'Chequeo embarazo',
        'fecha': '2025-10-18',
      },
      {
        'paciente': 'Ricardo Sánchez',
        'motivo': 'Dolor de oreja',
        'fecha': '2025-10-20',
      },
      {
        'paciente': 'Claudia Sheinbaun',
        'motivo': 'Consulta ortopedica',
        'fecha': '2025-10-22',
      },
      {
        'paciente': 'Andrés Mercedes',
        'motivo': 'Revisión auditiva',
        'fecha': '2025-10-25',
      },
    ];
 
    // Guardar cada cita en Firestore
    for (var cita in citas) {
      await FirebaseFirestore.instance.collection('DocApp').add({
        ...cita,
        'creadoEn': FieldValue.serverTimestamp(),
      });
    }
 
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡11 citas guardadas en Firestore!')),
      );
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Firebase')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _guardarCitasDemo(context),
          child: const Text('Guardar citas demo'),
        ),
      ),
    );
  }
}