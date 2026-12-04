import 'package:flutter/foundation.dart';
import '../models/product.dart';
class CartProvider extends ChangeNotifier {
  final List<Product> _products = [];
  List<Product> get products => List.unmodifiable(_products);
  int get totalItems => _products.length;
  double get totalPrice => _products.fold<double>(0, (total, product) => total + product.preco);
  void addProduct(Product product) {
    final nome = product.nome.trim();
    if (nome.isEmpty || !product.preco.isFinite || product.preco < 0) return;
    _products.add(Product(nome: nome, preco: product.preco));
    notifyListeners();
  }
  void removeProduct(int index) {
    if (index < 0 || index >= _products.length) return;
    _products.removeAt(index);
    notifyListeners();
  }
  void clearCart() {
    _products.clear();
    notifyListeners();
  }
}
