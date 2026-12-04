import 'package:flutter/material.dart';
import '../widgets/task_tile.dart';
import '../widgets/custom_button.dart';
// Exercício 9: lista de tarefas com estado local.
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});
  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}
class _TaskListScreenState extends State<TaskListScreen> {
  final controller = TextEditingController();
  final List<String> tarefas = [];
  void adicionar() {
    final texto = controller.text.trim();
    if (texto.isEmpty) return;
    setState(() => tarefas.add(texto));
    controller.clear();
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Lista de tarefas')), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
    TextField(controller: controller, decoration: const InputDecoration(labelText: 'Digite uma tarefa'), onSubmitted: (_) => adicionar()),
    const SizedBox(height: 12),
    CustomButton(texto: 'Adicionar', onPressed: adicionar),
    Expanded(child: tarefas.isEmpty ? const Center(child: Text('Nenhuma tarefa')) : ListView.builder(itemCount: tarefas.length, itemBuilder: (context, index) => TaskTile(tarefa: tarefas[index], onRemover: () => setState(() => tarefas.removeAt(index))))),
  ])));
}
