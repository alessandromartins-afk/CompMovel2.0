import 'package:flutter/widgets.dart';
import '../models/mensagem.dart';
import '../repositories/storage_repository.dart';
import '../services/lifecycle_service.dart';
class HomeViewModel extends ChangeNotifier {
  final storage = StorageRepository();
  late final LifecycleService lifecycle;
  String estado = WidgetsBinding.instance.lifecycleState?.name ?? 'iniciado';
  String horario = 'Não registrado', sync = 'Não registrado';
  final mensagens = <Mensagem>[];
  bool _disposed = false;
  HomeViewModel() {
    lifecycle = LifecycleService(onLifecycle)..start();
    refresh();
  }
  void update() { if (!_disposed) notifyListeners(); }
  Future<void> onLifecycle(AppLifecycleState state) async {
    estado = state.name;
    debugPrint(estado);
    update();
    if (state == AppLifecycleState.paused) {
      horario = DateTime.now().toIso8601String();
      await storage.save('background', horario);
    }
    if (state == AppLifecycleState.resumed) await refresh();
  }
  Future<void> refresh() async {
    horario = await storage.read('background');
    sync = await storage.read('sync');
    update();
  }
  void addMessage(String text) { mensagens.add(Mensagem(text)); update(); }
  @override
  void dispose() { _disposed = true; lifecycle.stop(); super.dispose(); }
}
