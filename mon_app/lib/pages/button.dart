import 'package:flutter/material.dart';

abstract class Button extends StatelessWidget {
  final String labelText;
  final VoidCallback? onPressed;
  const Button({super.key, required this.labelText,  this.onPressed});

  // mehode abstraite ou chaque boutton choisira son style
  ButtonStyle getStyle(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
        onPressed: onPressed,
        style: getStyle(context),
        child: Text(labelText)
      );
  }
}