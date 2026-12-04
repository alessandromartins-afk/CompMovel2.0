import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Perfil')),
    body: const Center(child: Padding(padding: EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.account_circle, size: 96),
      SizedBox(height: 16),
      Text('Estudante', style: TextStyle(fontSize: 24)),
      Text('Sistemas de Informação'),
      Text('Computação Móvel'),
    ]))),
  );
}
