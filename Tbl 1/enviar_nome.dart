import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'receber_nome.dart';
class EnviarNome extends StatelessWidget {
 const EnviarNome({super.key}); 
 @override Widget build(BuildContext context) => ExercisePage(title: 'Exercício 2', children: [ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReceberNome(nome: 'Maria'))), child: const Text('Enviar Nome'))]);
}
