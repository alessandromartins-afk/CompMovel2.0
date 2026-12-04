import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_tile.dart';
import 'cart_screen.dart';
import 'add_product_screen.dart';
class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});
  static const catalogo = [Product(nome: 'Arroz', preco: 5), Product(nome: 'Feijão', preco: 8), Product(nome: 'Macarrão', preco: 4)];
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(appBar: AppBar(title: const Text('Loja'), actions: [TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())), child: Text('Carrinho (${cart.totalItems})'))]), body: ListView(children: [for (final product in catalogo) ProductTile(product: product, trailing: IconButton(tooltip: 'Adicionar ao carrinho', icon: const Icon(Icons.add_shopping_cart), onPressed: () => context.read<CartProvider>().addProduct(product))), ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductScreen())), child: const Text('Adicionar produto personalizado'))]));
  }
}
