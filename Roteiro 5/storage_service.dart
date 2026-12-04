import 'package:shared_preferences/shared_preferences.dart';
class StorageService {
 Future<List<String>> loadList(String key) async => (await SharedPreferences.getInstance()).getStringList(key) ?? [];
 Future<void> saveList(String key, List<String> values) async {
  if (!await (await SharedPreferences.getInstance()).setStringList(key, values)) throw StateError('Falha ao salvar lista');
 }
 Future<String> loadText(String key) async => (await SharedPreferences.getInstance()).getString(key) ?? '';
 Future<void> saveText(String key, String value) async {
  if (!await (await SharedPreferences.getInstance()).setString(key, value)) throw StateError('Falha ao salvar texto');
 }
 Future<List<String>> loadTasks() => loadList('tasks');
 Future<void> saveTasks(List<String> tasks) => saveList('tasks', tasks);
}
