import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';
import '../repositories/storage_repository.dart';
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      WidgetsFlutterBinding.ensureInitialized();
      await Future.delayed(const Duration(seconds: 2));
      await StorageRepository().save('sync', DateTime.now().toIso8601String());
      debugPrint('Sincronização simulada concluída');
      return true;
    } catch (e) { return false; }
  });
}
class BackgroundService {
  static Future<void> initialize() => Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  Future<void> schedule() => Workmanager().registerPeriodicTask('syncTask', 'sincronizarDados', frequency: const Duration(minutes: 15));
  Future<void> once() => Workmanager().registerOneOffTask('sync-${DateTime.now().millisecondsSinceEpoch}', 'sincronizarDados');
  Future<void> cancel() => Workmanager().cancelByUniqueName('syncTask');
}
