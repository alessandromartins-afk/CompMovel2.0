import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'escolher_numero.dart';
class RetornoNumero extends StatefulWidget { const RetornoNumero({super.key}); @override State<RetornoNumero> createState() => _State(); }
class _State extends State<RetornoNumero> { int valor = 0;
 @override Widget build(BuildContext context) => ExercisePage(title: 'Exercício 3', children: [Text('Valor atual: $valor'), ElevatedButton(onPressed: () async { final resultado = await Navigator.push<int>(context, MaterialPageRoute(builder: (_) => const EscolherNumero())); if (!mounted || resultado == null) return; setState(() => valor = resultado); }, child: const Text('Escolher Número'))]); }
