import 'package:flutter/material.dart';
import '../services/text_file_service.dart';
class FilesScreen extends StatefulWidget {
  const FilesScreen({super.key});
  @override
  State<FilesScreen> createState() => _FilesScreenState();
}
class _FilesScreenState extends State<FilesScreen> {
  final service = TextFileService();
  final controller = TextEditingController();
  String message = 'Abra ou escreva um texto.';
  bool busy = false;
  Future<void> run(bool save) async {
    setState(() => busy = true);
    try {
      final result = save ? await service.salvar(controller.text) : await service.abrir();
      if (!mounted) return;
      setState(() { if (!save && result != null) controller.text = result; message = result == null ? 'Operação cancelada' : (save ? 'Arquivo salvo' : 'Arquivo aberto'); });
    } catch (e) { if (mounted) setState(() => message = 'Erro: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Arquivos de texto')),
    body: ListView(padding: const EdgeInsets.all(20), children: [Text(message),
      TextField(controller: controller, maxLines: 8, decoration: const InputDecoration(border: OutlineInputBorder())),
      ElevatedButton(onPressed: busy ? null : () => run(false), child: const Text('Abrir TXT')),
      ElevatedButton(onPressed: busy ? null : () => run(true), child: const Text('Salvar TXT')),
    ]));
}
