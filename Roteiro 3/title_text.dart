import 'package:flutter/material.dart';
// Exercício 3: título reutilizável.
class TitleText extends StatelessWidget {
  final String texto;
  const TitleText({super.key, required this.texto});
  @override
  Widget build(BuildContext context) => Text(texto, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold));
}
