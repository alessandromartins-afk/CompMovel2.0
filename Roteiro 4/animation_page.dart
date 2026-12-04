import 'package:flutter/material.dart';
class AnimationPage extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const AnimationPage({super.key, required this.title, required this.children});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: children))),
  );
}
