import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  bool _escuro = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Roteiro 01 - Flutter',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.claro,
    darkTheme: AppTheme.escuro,
    themeMode: _escuro ? ThemeMode.dark : ThemeMode.light,
    home: HomeScreen(escuro: _escuro, onTemaChanged: (valor) {
      setState(() => _escuro = valor);
    }),
  );
}
