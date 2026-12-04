import 'package:flutter/material.dart';
class ProfileInfo extends StatelessWidget {
 const ProfileInfo({super.key});
 @override Widget build(BuildContext context) => const Column(mainAxisSize: MainAxisSize.min, children: [Text('Maria Silva', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('Estudante de Sistemas de Informação', textAlign: TextAlign.center)]);
}
