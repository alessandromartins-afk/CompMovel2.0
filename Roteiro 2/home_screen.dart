import 'package:flutter/material.dart';
import 'perfil_screen.dart';
import 'acoes_screen.dart';
import 'produto_screen.dart';
import 'proporcoes_screen.dart';
import 'responsivo_screen.dart';
import 'login_screen.dart';
import '../widgets/menu_card.dart';
class HomeScreen extends StatelessWidget {
 const HomeScreen({super.key});
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Roteiro 02 — Layout')), body: ListView(padding: const EdgeInsets.all(16), children: [
MenuCard(title: '01 — Layout de perfil', screen: const PerfilScreen()),
MenuCard(title: '02 — Row de ações', screen: const AcoesScreen()),
MenuCard(title: '03 — Cartão de produto', screen: const ProdutoScreen()),
MenuCard(title: '04 — Duas colunas', screen: const ProporcoesScreen()),
MenuCard(title: '05 — Perfil responsivo', screen: const ResponsivoScreen()),
MenuCard(title: 'Experimento de login', screen: const LoginScreen()),
]));
}
