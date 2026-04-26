import 'package:flutter/material.dart';
import 'package:youkeep/app.dart';
import 'package:youkeep/theme.dart';

void main() {
  runApp(const Youkeep());
}

class Youkeep extends StatelessWidget {
  const Youkeep({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      home: Nav()
    );
  }
}