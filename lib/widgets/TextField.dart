import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  //final IconData icon;
  //final bool obscureText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    //required this.icon,
    //this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      //obscureText: obscureText,
      keyboardType: const TextInputType.numberWithOptions(),

      decoration: InputDecoration(
        labelText: labelText,
        //prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}
