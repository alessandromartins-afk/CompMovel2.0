import 'package:flutter/material.dart';
import '../models/product.dart';
String moeda(double valor) => 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
class ProductTile extends StatelessWidget {
  final Product product;
  final Widget trailing;
  const ProductTile({super.key, required this.product, required this.trailing});
  @override
  Widget build(BuildContext context) => ListTile(title: Text(product.nome), subtitle: Text(moeda(product.preco)), trailing: trailing);
}
