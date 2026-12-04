import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final Color cor;
  const CustomButton({super.key, required this.texto, required this.onPressed, this.cor = Colors.blue});
  @override
  Widget build(BuildContext context) => ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(backgroundColor: cor, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
    child: Text(texto),
  );
}
