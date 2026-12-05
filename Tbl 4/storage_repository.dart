import 'package:shared_preferences/shared_preferences.dart';
class StorageRepository {
  Future<void> save(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }
  Future<String> read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    return prefs.getString(key) ?? 'Não registrado';
  }
}
