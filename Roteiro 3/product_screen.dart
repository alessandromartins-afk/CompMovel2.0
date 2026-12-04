import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/title_text.dart';
import 'list_screen.dart';
class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Produtos')), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
    const TitleText(texto: 'Produtos'),
    CustomButton(texto: 'Ver lista', onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const ListScreen()))),
    CustomButton(texto: 'Voltar', onPressed: () => Navigator.pop(context)),
  ])));
}
