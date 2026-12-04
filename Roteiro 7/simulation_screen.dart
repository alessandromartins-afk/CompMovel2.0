import 'package:flutter/material.dart';
import '../services/simulation_service.dart';
class SimulationScreen extends StatefulWidget {
  const SimulationScreen({super.key});
  @override
  State<SimulationScreen> createState() => _SimulationScreenState();
}
class _SimulationScreenState extends State<SimulationScreen> {
  final service = SimulationService();
  String message = 'Permissão não solicitada';
  bool busy = false;
  Future<void> open() async {
    setState(() => busy = true);
    try {
      if (service.status == SimulatedStatus.denied) {
        final choice = await showDialog<SimulatedStatus>(context: context, builder: (ctx) => AlertDialog(
          title: const Text('Permissão simulada de câmera'), content: const Text('Permitir acesso?'), actions: [
            for (final entry in {'Negar': SimulatedStatus.denied, 'Negar permanentemente': SimulatedStatus.permanentlyDenied, 'Permitir': SimulatedStatus.granted}.entries)
              TextButton(onPressed: () => Navigator.pop(ctx, entry.value), child: Text(entry.key)),
          ]));
        if (choice == null || !mounted) return;
        service.status = choice;
      }
      final text = switch (service.status) {
        SimulatedStatus.granted => await service.takePhoto(),
        SimulatedStatus.denied => 'Permissão negada',
        SimulatedStatus.permanentlyDenied => 'Permissão bloqueada. Resete para simular configurações.',
      };
      if (mounted) setState(() => message = text);
    } finally { if (mounted) setState(() => busy = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Simulação')),
    body: ListView(padding: const EdgeInsets.all(20), children: [Text(message),
      ElevatedButton(onPressed: busy ? null : open, child: const Text('Abrir câmera simulada')),
      OutlinedButton(onPressed: busy ? null : () => setState(() { service.reset(); message = 'Permissão resetada'; }), child: const Text('Resetar permissão')),
    ]));
}
