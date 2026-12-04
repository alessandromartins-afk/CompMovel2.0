import 'package:flutter/material.dart';
import 'camera_screen.dart';
import 'files_screen.dart';
import 'location_screen.dart';
import 'simulation_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Roteiro 07 - Permissões')),
    body: ListView(children: [
      for (final entry in <String, Widget>{
        'Exemplo simulado': const SimulationScreen(),
        'Prático 1 - Câmera real': const CameraScreen(),
        'Prático 2 - Arquivos de texto': const FilesScreen(),
        'Prático 3 - Localização': const LocationScreen(),
      }.entries) ListTile(title: Text(entry.key), trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => entry.value))),
    ]),
  );
}
