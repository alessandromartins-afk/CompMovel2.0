import 'package:flutter/material.dart';
import 'tela_inicial.dart';
import 'enviar_nome.dart';
import 'retorno_3.dart';
import 'retorno_4.dart';
import 'cadastro_inicial.dart';
class HomeScreen extends StatelessWidget { const HomeScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('TBL 01 - Navegação')), body: ListView(children: [
ListTile(title: const Text('Exercício 1 — Navegação básica'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelaInicial()))),
ListTile(title: const Text('Exercício 2 — Enviar dados'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EnviarNome()))),
ListTile(title: const Text('Exercício 3 — Receber dados'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RetornoNumero()))),
ListTile(title: const Text('Exercício 4 — Entrada de dados'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RetornoDigitado()))),
ListTile(title: const Text('Exercício 5 — Fluxo completo'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CadastroInicial())))])); }
