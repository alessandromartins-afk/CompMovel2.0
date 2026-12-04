import 'package:flutter/material.dart';
import '../widgets/product_info.dart';
class ProporcoesScreen extends StatefulWidget {
 const ProporcoesScreen({super.key});
 @override State<ProporcoesScreen> createState() => _ProporcoesScreenState();
}
class _ProporcoesScreenState extends State<ProporcoesScreen> {
 bool maior = false;
 // flex 1:1 divide igualmente; 2:1 reserva dois terços ao primeiro bloco.
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Duas colunas')), body: ListView(padding: const EdgeInsets.all(16), children: [SwitchListTile(title: Text(maior ? 'Proporção 2:1' : 'Proporção 1:1'), value: maior, onChanged: (v) => setState(() => maior = v)), Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(flex: maior ? 2 : 1, child: Container(color: Colors.indigo.shade50, padding: const EdgeInsets.all(12), child: const ProductInfo())), Expanded(child: Container(color: Colors.green.shade50, padding: const EdgeInsets.all(12), child: const FittedBox(fit: BoxFit.scaleDown, child: Icon(Icons.headphones, size: 80))))])]));
}
