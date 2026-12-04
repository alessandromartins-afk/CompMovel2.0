import 'package:flutter/material.dart';
import '../widgets/menu_tile.dart';
import 'task_screen.dart';
import 'page_screen.dart';
import 'form_screen.dart';
import 'cart_screen.dart';
class HomeScreen extends StatelessWidget {
 const HomeScreen({super.key});
 @override
 Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Roteiro 05')), body: ListView(padding: const EdgeInsets.all(16), children: const [
 MenuTile(title: '1 e 2 — Lista de tarefas', screen: TaskScreen()),
 MenuTile(title: '3 — Última página', screen: PageScreen()),
 MenuTile(title: '4 — Formulário auto-save', screen: FormScreen()),
 MenuTile(title: '5 — Carrinho', screen: CartScreen()),
 ]));
}
