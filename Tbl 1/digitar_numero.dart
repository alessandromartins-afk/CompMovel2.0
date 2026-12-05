import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';

class DigitarNumero extends StatefulWidget { const DigitarNumero({super.key}); @override State<DigitarNumero> createState() => _State(); }
class _State extends State<DigitarNumero> { final controller = TextEditingController(); String? erro;
 @override void dispose() { controller.dispose(); super.dispose(); }
 @override Widget build(BuildContext context) => ExercisePage(title: 'Digite um número', children: [TextField(controller: controller, keyboardType: const TextInputType.numberWithOptions(signed: true), decoration: InputDecoration(labelText: 'Número inteiro', errorText: erro)), ElevatedButton(onPressed: () { final valor = int.tryParse(controller.text.trim()); if (valor == null) { setState(() => erro = 'Digite um inteiro válido'); return; } Navigator.pop(context, valor); }, child: const Text('Enviar'))]); }
