import 'package:flutter/material.dart';
import '../widgets/product_tile.dart';
class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}
class _ListScreenState extends State<ListScreen> {
  final List<String> produtos = ['Arroz', 'Feijão', 'Macarrão', 'Leite', 'Café'];
  bool dinamica = false;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Lista de Produtos')), body: Column(children: [
    SwitchListTile(title: const Text('Usar ListView.builder'), value: dinamica, onChanged: (valor) => setState(() => dinamica = valor)),
    Expanded(child: dinamica
      // Exercícios 6 a 8: criação sob demanda usando index.
      ? ListView.builder(itemCount: produtos.length, itemBuilder: (context, index) => ProductTile(nome: produtos[index]))
      // Exercício 5: ListView simples com ListTile.
      : ListView(children: produtos.map((nome) => ListTile(title: Text(nome))).toList())),
  ]));
}
