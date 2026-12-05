import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'tela_confirmacao.dart';
class TelaCadastro extends StatefulWidget { const TelaCadastro({super.key}); @override State<TelaCadastro> createState() => _State(); }
class _State extends State<TelaCadastro> { final nome = TextEditingController(); final idade = TextEditingController(); String? erro;
 @override void dispose() { nome.dispose(); idade.dispose(); super.dispose(); }
 @override Widget build(BuildContext context) => ExercisePage(title: 'Cadastro', children: [TextField(controller: nome, decoration: const InputDecoration(labelText: 'Nome')), TextField(controller: idade, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Idade')), if (erro != null) Text(erro!), ElevatedButton(onPressed: () async { final n = nome.text.trim(); final i = int.tryParse(idade.text.trim()); if (n.isEmpty || i == null || i < 0) { setState(() => erro = 'Informe nome e idade válida'); return; } final retorno = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => TelaConfirmacao(nome: n, idade: i))); if (!mounted || retorno == null) return; Navigator.pop(context, retorno); }, child: const Text('Avançar'))]); }
