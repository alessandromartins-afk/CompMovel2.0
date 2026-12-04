import 'package:flutter/material.dart';
import '../widgets/animation_page.dart';
// Exercício 5: Animações combinadas
class CombinedScreen extends StatefulWidget {
  const CombinedScreen({super.key});
  @override
  State<CombinedScreen> createState() => _CombinedScreenState();
}
class _CombinedScreenState extends State<CombinedScreen> {
  bool active = false;
  void toggle() => setState(() => active = !active);
  @override
  Widget build(BuildContext context) => AnimationPage(title: '5 — Animações combinadas', children: [
    AnimatedContainer(duration: const Duration(milliseconds: 600), curve: Curves.easeInOut, width: active ? 240 : 130, height: active ? 220 : 100, color: active ? Colors.green : Colors.blue, alignment: Alignment.center, child: AnimatedOpacity(duration: const Duration(milliseconds: 600), opacity: active ? 1 : 0, child: const Text('Olá!', style: TextStyle(color: Colors.white, fontSize: 24)))),
const SizedBox(height: 24),
ElevatedButton(onPressed: toggle, child: const Text('Animar')),
  ]);
}
