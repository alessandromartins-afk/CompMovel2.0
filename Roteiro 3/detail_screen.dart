import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/title_text.dart';
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Detalhe')), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
    const TitleText(texto: 'Detalhe'),
    const SizedBox(height: 20),
    CustomButton(texto: 'Voltar', onPressed: () => Navigator.pop(context)),
  ])));
}
