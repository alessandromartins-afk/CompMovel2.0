import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/camera_service.dart';
import '../services/permission_service.dart';
class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}
class _CameraScreenState extends State<CameraScreen> {
  final permissions = PermissionService();
  final camera = CameraService();
  File? image;
  String message = 'Nenhuma ação realizada';
  bool busy = false, blocked = false;
  Future<void> capture() async {
    setState(() => busy = true);
    try {
      final status = await permissions.requestCamera();
      if (!mounted) return;
      setState(() { message = permissions.describe(status); blocked = status.isPermanentlyDenied; });
      if (!status.isGranted) return;
      final photo = await camera.tirarFoto();
      if (!mounted) return;
      setState(() { if (photo != null) image = photo; message = photo == null ? 'Captura cancelada' : 'Foto capturada!'; });
    } catch (e) { if (mounted) setState(() => message = 'Erro: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Câmera real')),
    body: ListView(padding: const EdgeInsets.all(20), children: [Text(message),
      if (image != null) Image.file(image!, height: 250),
      ElevatedButton(onPressed: busy ? null : capture, child: const Text('Tirar foto')),
      if (blocked) OutlinedButton(onPressed: () async { await permissions.settings(); }, child: const Text('Abrir configurações')),
    ]));
}
