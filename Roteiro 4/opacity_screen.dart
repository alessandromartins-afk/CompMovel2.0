import 'package:flutter/material.dart';
import '../widgets/animation_page.dart';
// Exercício 3: Opacidade
class OpacityScreen extends StatefulWidget {
  const OpacityScreen({super.key});
  @override
  State<OpacityScreen> createState() => _OpacityScreenState();
}
class _OpacityScreenState extends State<OpacityScreen> {
  bool active = false;
  void toggle() => setState(() => active = !active);
  @override
  Widget build(BuildContext context) => AnimationPage(title: '3 — Opacidade', children: [
    AnimatedOpacity(duration: const Duration(milliseconds: 500), opacity: active ? 1 : 0, child: const Text('Texto animado', style: TextStyle(fontSize: 24))),
const SizedBox(height: 24),
ElevatedButton(onPressed: toggle, child: Text(active ? 'Esconder' : 'Mostrar')),
  ]);
}
