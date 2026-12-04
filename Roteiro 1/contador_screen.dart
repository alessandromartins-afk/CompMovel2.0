import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

// Exemplo do roteiro: estado privado e atualização com setState.
class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});
  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}
class _ContadorScreenState extends State<ContadorScreen> {
  int _counter = 0;
  void _incrementCounter() => setState(() => _counter++);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Contador')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Text('Você pressionou o botão:'),
      Text('$_counter', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 16),
      CustomButton(texto: 'Zerar', onPressed: () => setState(() => _counter = 0)),
    ])),
    floatingActionButton: FloatingActionButton(onPressed: _incrementCounter, tooltip: 'Incrementar', child: const Icon(Icons.add)),
  );
}
