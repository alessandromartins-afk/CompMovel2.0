import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'tela_detalhe.dart';
class TelaInicial extends StatelessWidget {
 const TelaInicial({super.key}); 
 @override Widget build(BuildContext context) => ExercisePage(title: 'Exercício 1', children: [const Text('Você está na Tela Inicial'), ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelaDetalhe())), child: const Text('Ir para Detalhe'))]);
}
