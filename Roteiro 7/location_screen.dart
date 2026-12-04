import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/permission_service.dart';
class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});
  @override
  State<LocationScreen> createState() => _LocationScreenState();
}
class _LocationScreenState extends State<LocationScreen> {
  final service = PermissionService();
  String message = 'Permissão não solicitada';
  bool blocked = false, busy = false;
  Future<void> request() async {
    setState(() => busy = true);
    try {
      final status = await service.requestLocation();
      if (mounted) setState(() { message = service.describe(status); blocked = status.isPermanentlyDenied; });
    } catch (e) { if (mounted) setState(() => message = 'Erro: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Localização')),
    body: ListView(padding: const EdgeInsets.all(20), children: [Text(message),
      ElevatedButton(onPressed: busy ? null : request, child: const Text('Solicitar localização')),
      if (blocked) OutlinedButton(onPressed: () async { await service.settings(); }, child: const Text('Abrir configurações')),
    ]));
}
