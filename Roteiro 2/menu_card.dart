import 'package:flutter/material.dart';
class MenuCard extends StatelessWidget {
 const MenuCard({super.key, required this.title, required this.screen});
 final String title; final Widget screen;
 @override Widget build(BuildContext context) => Card(child: ListTile(title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen))));
}
