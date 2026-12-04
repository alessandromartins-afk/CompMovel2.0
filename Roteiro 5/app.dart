import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
class MyApp extends StatelessWidget {
 const MyApp({super.key});
 @override
 Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, title: 'Persistência de Dados', theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true), home: const HomeScreen());
}
