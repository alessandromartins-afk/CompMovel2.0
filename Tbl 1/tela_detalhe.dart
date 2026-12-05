import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';

class TelaDetalhe extends StatelessWidget {
 const TelaDetalhe({super.key}); 
 @override Widget build(BuildContext context) => ExercisePage(title: 'Detalhe', children: [const Text('Você está na Tela de Detalhe'), ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Voltar'))]);
}
