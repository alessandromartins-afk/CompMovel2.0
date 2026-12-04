import 'package:flutter/material.dart';
import '../widgets/menu_card.dart';
import 'contador_screen.dart';
import 'perfil_screen.dart';
import 'configuracoes_screen.dart';

class HomeScreen extends StatelessWidget {
  final bool escuro;
  final ValueChanged<bool> onTemaChanged;
  const HomeScreen({super.key, required this.escuro, required this.onTemaChanged});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Roteiro 01 - Flutter')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Text('Introdução ao Flutter', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 16),
      MenuCard(titulo: 'Contador', icone: Icons.add_circle_outline, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContadorScreen()))),
      MenuCard(titulo: 'Perfil', icone: Icons.person, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerfilScreen()))),
      MenuCard(titulo: 'Configurações', icone: Icons.settings, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ConfiguracoesScreen(escuro: escuro, onTemaChanged: onTemaChanged)))),
    ]),
  );
}
