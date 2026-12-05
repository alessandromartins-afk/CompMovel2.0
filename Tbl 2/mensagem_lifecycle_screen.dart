import 'package:flutter/material.dart';
class MensagemLifecycleScreen extends StatefulWidget {
  const MensagemLifecycleScreen({super.key});
  @override
  State<MensagemLifecycleScreen> createState() => _MensagemLifecycleScreenState();
}
class _MensagemLifecycleScreenState extends State<MensagemLifecycleScreen> {
  bool mensagemVisivel = true;
  final controller = TextEditingController();
  @override
  void initState() { super.initState(); debugPrint('Tela iniciada'); }
  @override
  void dispose() { controller.dispose(); debugPrint('Tela finalizada'); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    debugPrint('Tela reconstruída');
    return Scaffold(appBar: AppBar(title: const Text('Ciclo de vida')), body: ListView(padding: const EdgeInsets.all(20), children: [
      TextField(controller: controller, decoration: const InputDecoration(labelText: 'Digite algo')),
      if (mensagemVisivel) const Text('Mensagem visível'),
      ElevatedButton(onPressed: () => setState(() => mensagemVisivel = !mensagemVisivel), child: Text(mensagemVisivel ? 'Esconder mensagem' : 'Mostrar mensagem')),
      ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Fechar tela')),
    ]));
  }
}
