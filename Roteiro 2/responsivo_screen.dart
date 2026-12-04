import 'package:flutter/material.dart';
import '../widgets/profile_info.dart';
class ResponsivoScreen extends StatelessWidget {
 const ResponsivoScreen({super.key});
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Perfil responsivo')), body: LayoutBuilder(builder: (context, constraints) { final wide = constraints.maxWidth >= 600; final largura = MediaQuery.sizeOf(context).width; return Center(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [if(wide) const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.person, size: 100), SizedBox(width: 24), Flexible(child: ProfileInfo())]) else const Column(children: [Icon(Icons.person, size: 100), SizedBox(height: 20), ProfileInfo()]), const SizedBox(height: 24), Text('Largura: ${largura.toStringAsFixed(0)}'), Container(width: largura * 0.8, height: 12, color: Colors.indigo)]))); }));
}
