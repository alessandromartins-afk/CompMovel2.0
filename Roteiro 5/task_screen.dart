import 'package:flutter/material.dart';
import '../services/storage_service.dart';
class TaskScreen extends StatefulWidget {
 const TaskScreen({super.key});
 @override State<TaskScreen> createState() => _TaskScreenState();
}
class _TaskScreenState extends State<TaskScreen> {
 final storage = StorageService();
 final controller = TextEditingController();
 List<String> items = []; bool busy = true; String? error;
 @override void initState() { super.initState(); load(); }
 Future<void> load() async {
 try { final result = await storage.loadList('tasks'); if(mounted) setState(() => items = result); } catch(e) { if(mounted) setState(() => error = '$e'); } finally { if(mounted) setState(() => busy = false); }
 }
 Future<void> save(List<String> next) async {
 if(busy) return; setState(() {busy = true; error = null;});
 try { await storage.saveList('tasks', next); if(mounted) setState(() => items = next); } catch(e) {if(mounted) setState(() => error = '$e');} finally {if(mounted) setState(() => busy = false);}
 }
 @override void dispose() { controller.dispose(); super.dispose(); }
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Lista de tarefas')), body: ListView(padding: const EdgeInsets.all(16), children: [
 TextField(controller: controller, enabled: !busy, decoration: const InputDecoration(labelText: 'Nova tarefa')), ElevatedButton(onPressed: busy ? null : () { final value = controller.text.trim(); if(value.isNotEmpty) { controller.clear(); save([...items, value]); } }, child: const Text('Adicionar')), ElevatedButton(onPressed: busy || items.isEmpty ? null : () => save([]), child: const Text('Limpar tudo')),
 if(busy) const LinearProgressIndicator(),
 if(error != null) Text(error!),
 if(!busy && items.isEmpty) const Text('Lista vazia'),
 for(int i=0;i<items.length;i++) ListTile(title: Text(items[i]), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: busy ? null : () => save([...items]..removeAt(i)))),
 ]));
}
