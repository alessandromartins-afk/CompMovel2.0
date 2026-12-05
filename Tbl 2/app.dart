import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'TBL 02', debugShowCheckedModeBanner: false, theme: ThemeData(colorSchemeSeed: Colors.red, useMaterial3: true), home: const HomeScreen());
}
