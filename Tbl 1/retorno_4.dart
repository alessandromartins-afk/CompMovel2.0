import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'digitar_numero.dart';
class RetornoDigitado extends StatefulWidget { const RetornoDigitado({super.key}); @override State<RetornoDigitado> createState() => _State(); }
class _State extends State<RetornoDigitado> { int valor = 0;
 @override Widget build(BuildContext context) => ExercisePage(title: 'Exercício 4', children: [Text('Valor atual: $valor'), ElevatedButton(onPressed: () async { final resultado = await Navigator.push<int>(context, MaterialPageRoute(builder: (_) => const DigitarNumero())); if (!mounted || resultado == null) return; setState(() => valor = resultado); }, child: const Text('Escolher Número'))]); }
