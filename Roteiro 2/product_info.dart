import 'package:flutter/material.dart';
class ProductInfo extends StatelessWidget {
 const ProductInfo({super.key});
 @override Widget build(BuildContext context) => const Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Fone Bluetooth', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), SizedBox(height: 8), Text('Fone sem fio com estojo de recarga.'), SizedBox(height: 8), Text('R\$ 149,90')]);
}
