import 'package:flutter/material.dart';
import '../widgets/product_info.dart';
class ProdutoScreen extends StatelessWidget {
 const ProdutoScreen({super.key});
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Cartão de produto')), body: Center(child: SingleChildScrollView(child: Container(margin: const EdgeInsets.all(16), constraints: const BoxConstraints(maxWidth: 480), decoration: BoxDecoration(border: Border.all(color: Colors.indigo), borderRadius: BorderRadius.circular(16)), child: Padding(padding: const EdgeInsets.all(16), child: Column(mainAxisSize: MainAxisSize.min, children: [const Row(children: [Icon(Icons.headphones, size: 56), SizedBox(width: 16), Expanded(child: ProductInfo())]), const SizedBox(height: 20), ElevatedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Compra simulada'))), child: const Text('Comprar'))]))))));
}
