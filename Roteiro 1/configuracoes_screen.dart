import 'package:flutter/material.dart';

class ConfiguracoesScreen extends StatefulWidget {
  final bool escuro;
  final ValueChanged<bool> onTemaChanged;
  const ConfiguracoesScreen({super.key, required this.escuro, required this.onTemaChanged});
  @override
  State<ConfiguracoesScreen> createState() => _ConfiguracoesScreenState();
}
class _ConfiguracoesScreenState extends State<ConfiguracoesScreen> {
  late bool _escuro;
  bool _notificacoes = true;
  @override
  void initState() { super.initState(); _escuro = widget.escuro; }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Configurações')),
    body: ListView(children: [
      SwitchListTile(title: const Text('Tema escuro'), value: _escuro, onChanged: (valor) {
        setState(() => _escuro = valor);
        widget.onTemaChanged(valor);
      }),
      SwitchListTile(title: const Text('Notificações (demonstração)'), value: _notificacoes, onChanged: (valor) => setState(() => _notificacoes = valor)),
    ]),
  );
}
