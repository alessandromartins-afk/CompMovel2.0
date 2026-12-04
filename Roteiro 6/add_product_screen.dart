import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}
class _AddProductScreenState extends State<AddProductScreen> {
  final nome = TextEditingController();
  final preco = TextEditingController();
  @override
  void dispose() { nome.dispose(); preco.dispose(); super.dispose(); }
  void adicionar() {
    final valor = double.tryParse(preco.text.replaceAll(',', '.'));
    if (nome.text.trim().isEmpty || valor == null || !valor.isFinite || valor < 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Informe nome e preço válidos.'))); return;
    }
    context.read<CartProvider>().addProduct(Product(nome: nome.text, preco: valor));
    nome.clear(); preco.clear();
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Novo produto')), body: ListView(padding: const EdgeInsets.all(16), children: [TextField(controller: nome, decoration: const InputDecoration(labelText: 'Nome')), TextField(controller: preco, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Preço')), ElevatedButton(onPressed: adicionar, child: const Text('Adicionar ao carrinho'))]));
}
