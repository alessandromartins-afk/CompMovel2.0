import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';

class TelaConfirmacao extends StatelessWidget {
 const TelaConfirmacao({super.key, required this.nome, required this.idade}); final String nome; final int idade;
 @override Widget build(BuildContext context) => ExercisePage(title: 'Confirmação', children: [Text('Confirmar cadastro de $nome, $idade anos?'), ElevatedButton(onPressed: () => Navigator.pop(context, 'Cadastro confirmado: $nome, $idade anos'), child: const Text('Confirmar')), OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Voltar'))]);
}
