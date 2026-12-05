import 'package:flutter/material.dart';
class ExercisePage extends StatelessWidget {
 const ExercisePage({super.key, required this.title, required this.children});
 final String title; final List<Widget> children;
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(title)), body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: children.map((w) => Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: w)).toList()))));
}
