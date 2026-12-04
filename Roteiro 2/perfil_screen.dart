import 'package:flutter/material.dart';
import '../widgets/profile_info.dart';
class PerfilScreen extends StatelessWidget {
 const PerfilScreen({super.key});
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Meu perfil')), body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.person, size: 90), const SizedBox(height: 20), const ProfileInfo(), const SizedBox(height: 24), ElevatedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Perfil selecionado'))), child: const Text('Ver perfil'))]))));
}
