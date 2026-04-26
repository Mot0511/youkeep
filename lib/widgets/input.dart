import 'package:flutter/material.dart';

class InputWidget extends StatelessWidget {
  const InputWidget({
    super.key,
    required this.controller,
    required this.hint
  });

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Color(0xff636363), fontSize: 15, fontWeight: FontWeight.normal),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
        )
      ),
    );
  }
}