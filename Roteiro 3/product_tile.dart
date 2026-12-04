import 'package:flutter/material.dart';
// Exercícios 7 e 8: componente reutilizável com ícones e subtítulo.
class ProductTile extends StatelessWidget {
  final String nome;
  const ProductTile({super.key, required this.nome});
  @override
  Widget build(BuildContext context) => ListTile(leading: const Icon(Icons.shopping_cart), title: Text(nome), subtitle: const Text('Produto disponível'), trailing: const Icon(Icons.arrow_forward_ios));
}
