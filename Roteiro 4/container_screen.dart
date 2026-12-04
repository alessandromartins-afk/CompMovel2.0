import 'package:flutter/material.dart';
import '../widgets/animation_page.dart';
// Exercício 1: Cor e altura
class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});
  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}
class _ContainerScreenState extends State<ContainerScreen> {
  bool active = false;
  void toggle() => setState(() => active = !active);
  @override
  Widget build(BuildContext context) => AnimationPage(title: '1 — Cor e altura', children: [
    AnimatedContainer(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut, width: 160, height: active ? 220 : 100, color: active ? Colors.orange : Colors.blue),
const SizedBox(height: 24),
ElevatedButton(onPressed: toggle, child: const Text('Animar')),
  ]);
}
