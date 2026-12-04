import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final String titulo;
  final IconData icone;
  final VoidCallback onTap;
  const MenuCard({super.key, required this.titulo, required this.icone, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(icone), title: Text(titulo), trailing: const Icon(Icons.chevron_right), onTap: onTap));
}
