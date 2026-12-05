import 'package:flutter/material.dart';
import '../widgets/exercise_page.dart';
import 'tela_cadastro.dart';
class CadastroInicial extends StatefulWidget { const CadastroInicial({super.key}); @override State<CadastroInicial> createState() => _State(); }
class _State extends State<CadastroInicial> { String resultado = 'Nenhum cadastro confirmado';
 @override Widget build(BuildContext context) => ExercisePage(title: 'Exercício 5', children: [Text(resultado), ElevatedButton(onPressed: () async { final retorno = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const TelaCadastro())); if (!mounted || retorno == null) return; setState(() => resultado = retorno); }, child: const Text('Iniciar cadastro'))]); }
