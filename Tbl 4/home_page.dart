import 'package:flutter/material.dart';
import '../viewmodels/home_viewmodel.dart';
import '../services/background_service.dart';
import '../services/notification_service.dart';
import 'pedido_page.dart';
class HomePage extends StatefulWidget {
  final bool firebaseReady;
  const HomePage({super.key, required this.firebaseReady});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  late final HomeViewModel vm;
  final background = BackgroundService();
  final notifications = NotificationService();
  String token = 'Firebase não configurado';
  @override
  void initState() {
    super.initState();
    vm = HomeViewModel();
    if (widget.firebaseReady) WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) setup(); });
  }
  Future<void> setup() async {
    try {
      final result = await notifications.start((m) {
        if (mounted) vm.addMessage(m.notification?.body ?? m.data['mensagem']?.toString() ?? 'Nova mensagem');
      }, (m) {
        final id = m.data['pedidoId']?.toString();
        if (mounted && id != null && id.isNotEmpty) openOrder(id);
      });
      if (mounted) setState(() => token = result ?? 'Token indisponível');
    } catch (e) { if (mounted) setState(() => token = 'Erro: $e'); }
  }
  Future<void> openOrder(String id) async {
    await vm.storage.save('ultimoPedido', id);
    if (!mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => PedidoPage(pedidoId: id)));
  }
  Future<void> action(Future<void> Function() task) async {
    String msg;
    try { await task(); msg = 'Solicitação registrada'; } catch (e) { msg = 'Erro: $e'; }
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
  @override
  void dispose() { notifications.dispose(); vm.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TBL 04 — Background')),
    body: ListenableBuilder(listenable: vm, builder: (context, _) => ListView(padding: const EdgeInsets.all(16), children: [
      const Text('1 — Lifecycle'), Text('Estado: ${vm.estado}'),
      const Divider(), const Text('2 — Último horário em background'), Text(vm.horario),
      const Divider(), const Text('3 — WorkManager'), Text('Última sincronização: ${vm.sync}'),
      ElevatedButton(onPressed: () => action(background.schedule), child: const Text('Agendar a cada 15 minutos')),
      ElevatedButton(onPressed: () => action(background.once), child: const Text('Agendar uma vez')),
      OutlinedButton(onPressed: () => action(background.cancel), child: const Text('Cancelar periódica')),
      OutlinedButton(onPressed: vm.refresh, child: const Text('Atualizar dados')),
      const Divider(), const Text('4 — Notificações FCM'), SelectableText(token),
      ElevatedButton(onPressed: () => openOrder('123'), child: const Text('Simular abertura do pedido')),
      const Divider(), const Text('5 — Conversa em foreground'),
      ElevatedButton(onPressed: () => vm.addMessage('Mensagem simulada'), child: const Text('Simular mensagem')),
      if (vm.mensagens.isEmpty) const Text('Nenhuma mensagem'),
      ...vm.mensagens.map((m) => ListTile(title: Text(m.texto), subtitle: Text(m.horario.toLocal().toString()))),
    ])),
  );
}
