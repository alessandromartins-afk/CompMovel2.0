import 'package:flutter/material.dart';
import 'container_screen.dart';
import 'icon_screen.dart';
import 'opacity_screen.dart';
import 'card_screen.dart';
import 'combined_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[const ContainerScreen(), const IconScreen(), const OpacityScreen(), const CardScreen(), const CombinedScreen()];
    const titles = ['Cor e altura', 'Ícone animado', 'Opacidade', 'Card expansível', 'Animações combinadas'];
    return Scaffold(appBar: AppBar(title: const Text('Roteiro 04 — Animações')), body: ListView.builder(itemCount: pages.length, itemBuilder: (context, index) => ListTile(title: Text('${index + 1} — ${titles[index]}'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => pages[index])))));
  }
}
