import 'package:flutter/material.dart';
class MenuTile extends StatelessWidget {
 final String title; final Widget screen;
 const MenuTile({super.key, required this.title, required this.screen});
 @override
 Widget build(BuildContext context) => Card(child: ListTile(title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen))));
}
