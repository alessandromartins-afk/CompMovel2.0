import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';

class ReceberNome extends StatelessWidget {
 const ReceberNome({super.key, required this.nome}); final String nome;
 @override Widget build(BuildContext context) => ExercisePage(title: 'Tela 2', children: [Text('Olá, $nome')]);
}
