import 'package:flutter/material.dart';
import '../widgets/animation_page.dart';
// Exercício 2: Ícone animado
class IconScreen extends StatefulWidget {
  const IconScreen({super.key});
  @override
  State<IconScreen> createState() => _IconScreenState();
}
class _IconScreenState extends State<IconScreen> {
  bool active = false;
  void toggle() => setState(() => active = !active);
  @override
  Widget build(BuildContext context) => AnimationPage(title: '2 — Ícone animado', children: [
    AnimatedContainer(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut, width: active ? 150 : 70, height: active ? 150 : 70, onEnd: () { if (active) toggle(); }, child: const FittedBox(child: Icon(Icons.favorite, color: Colors.red))),
const SizedBox(height: 24),
ElevatedButton(onPressed: active ? null : toggle, child: const Text('Animar ícone')),
  ]);
}
