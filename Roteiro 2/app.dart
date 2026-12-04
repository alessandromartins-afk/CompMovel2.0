import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
class MyApp extends StatelessWidget {
 const MyApp({super.key});
 @override Widget build(BuildContext context) => MaterialApp(title: 'Roteiro 02', debugShowCheckedModeBanner: false, theme: appTheme, home: const HomeScreen());
}
