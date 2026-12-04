import 'package:flutter/material.dart';
class TaskTile extends StatelessWidget {
  final String tarefa;
  final VoidCallback onRemover;
  const TaskTile({super.key, required this.tarefa, required this.onRemover});
  @override
  Widget build(BuildContext context) => ListTile(title: Text(tarefa), leading: const Icon(Icons.task_alt), trailing: IconButton(tooltip: 'Remover tarefa', icon: const Icon(Icons.delete_outline), onPressed: onRemover));
}
