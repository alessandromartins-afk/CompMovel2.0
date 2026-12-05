import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';

class EscolherNumero extends StatelessWidget {
 const EscolherNumero({super.key}); 
 @override Widget build(BuildContext context) => ExercisePage(title: 'Escolher número', children: [ElevatedButton(onPressed: () => Navigator.pop(context, 10), child: const Text('Enviar 10')), ElevatedButton(onPressed: () => Navigator.pop(context, 20), child: const Text('Enviar 20'))]);
}
