import 'package:flutter/material.dart';
class PedidoPage extends StatelessWidget {
  final String pedidoId;
  const PedidoPage({super.key, required this.pedidoId});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Pedido')), body: Center(child: Text('Pedido $pedidoId — saiu para entrega (simulação)')));
}
