import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/title_text.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';
import 'product_screen.dart';
import 'list_screen.dart';
import 'task_list_screen.dart';
// Exercícios 2 e 4: navegação entre telas.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    void abrir(Widget tela) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => tela));
    return Scaffold(appBar: AppBar(title: const Text('Home')), body: ListView(padding: const EdgeInsets.all(24), children: [
      const TitleText(texto: 'Roteiro 03 — Organização e listas'),
      const SizedBox(height: 24),
      CustomButton(texto: 'Ir para Detalhe', onPressed: () => abrir(const DetailScreen())),
      CustomButton(texto: 'Ir para Perfil', onPressed: () => abrir(const ProfileScreen())),
      CustomButton(texto: 'Produtos', onPressed: () => abrir(const ProductScreen())),
      CustomButton(texto: 'Lista de produtos', onPressed: () => abrir(const ListScreen())),
      CustomButton(texto: 'Lista de tarefas', onPressed: () => abrir(const TaskListScreen())),
    ]));
  }
}
