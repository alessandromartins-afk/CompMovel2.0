import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_tile.dart';
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  Future<void> remover(BuildContext context, int index) async {
    final cart = context.read<CartProvider>();
    final confirmado = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(title: const Text('Remover produto?'), actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')), TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Remover'))]));
    if (context.mounted && confirmado == true) cart.removeProduct(index);
  }
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(appBar: AppBar(title: Text('Carrinho (${cart.totalItems})')), body: Column(children: [Expanded(child: cart.products.isEmpty ? const Center(child: Text('Carrinho vazio')) : ListView.builder(itemCount: cart.totalItems, itemBuilder: (_, i) => ProductTile(product: cart.products[i], trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => remover(context, i))))), Padding(padding: const EdgeInsets.all(16), child: Text('Total: ${moeda(cart.totalPrice)}')), ElevatedButton(onPressed: cart.totalItems == 0 ? null : () => context.read<CartProvider>().clearCart(), child: const Text('Limpar carrinho')), const SizedBox(height: 16)]));
  }
}
