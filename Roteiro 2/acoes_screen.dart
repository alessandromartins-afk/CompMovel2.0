import 'package:flutter/material.dart';
class AcoesScreen extends StatefulWidget {
 const AcoesScreen({super.key});
 @override State<AcoesScreen> createState() => _AcoesScreenState();
}
class _AcoesScreenState extends State<AcoesScreen> {
 MainAxisAlignment alignment = MainAxisAlignment.spaceBetween;
 // spaceBetween: espaço apenas entre os filhos.
 // spaceAround: espaço nas bordas igual à metade do espaço entre filhos.
 // spaceEvenly: todos os espaços iguais, inclusive nas bordas.
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Row de ações')), body: ListView(padding: const EdgeInsets.all(12), children: [DropdownButton<MainAxisAlignment>(isExpanded: true, value: alignment, items: [MainAxisAlignment.start, MainAxisAlignment.center, MainAxisAlignment.spaceBetween, MainAxisAlignment.spaceAround, MainAxisAlignment.spaceEvenly].map((a) => DropdownMenuItem(value: a, child: Text(a.name))).toList(), onChanged: (a) {if(a != null) setState(() => alignment = a);}), const SizedBox(height: 24), Row(mainAxisAlignment: alignment, children: const [ActionItem(icon: Icons.home, label: 'Início'), ActionItem(icon: Icons.search, label: 'Pesquisar'), ActionItem(icon: Icons.person, label: 'Perfil')])]));
}
class ActionItem extends StatelessWidget {
 const ActionItem({super.key, required this.icon, required this.label});
 final IconData icon; final String label;
 @override Widget build(BuildContext context) => InkWell(onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(label))), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon), Text(label)]));
}
