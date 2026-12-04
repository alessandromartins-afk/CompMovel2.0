import 'package:flutter/material.dart';
import '../widgets/animation_page.dart';
// Exercício 4: Card expansível
class CardScreen extends StatefulWidget {
  const CardScreen({super.key});
  @override
  State<CardScreen> createState() => _CardScreenState();
}
class _CardScreenState extends State<CardScreen> {
  bool active = false;
  void toggle() => setState(() => active = !active);
  @override
  Widget build(BuildContext context) => AnimationPage(title: '4 — Card expansível', children: [
    GestureDetector(onTap: toggle, child: Card(child: AnimatedContainer(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut, width: 240, height: active ? 220 : 90, alignment: Alignment.center, child: Text(active ? 'Clique para recolher' : 'Clique para expandir')))),
  ]);
}
