import 'package:flutter/material.dart';

final baseTextStyle = TextStyle(color: Colors.white);

final textTheme = TextTheme(
  titleLarge: baseTextStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w700),

  labelLarge: baseTextStyle.copyWith(fontSize: 18),
  labelMedium: baseTextStyle.copyWith(fontSize: 16),
  labelSmall: baseTextStyle.copyWith(fontSize: 14),

  bodyMedium: baseTextStyle.copyWith(fontSize: 14),
);

final ColorScheme colorScheme = const ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF00819B),
  onPrimary: Colors.black, 
  secondary: Color(0xFF002B33),
  onSecondary: Colors.white, 
  error: Color.fromARGB(255, 153, 10, 0), 
  onError: Color.fromARGB(255, 0, 0, 0), 
  surface: Color(0xFF00819B),
  onSurface: Color.fromARGB(255, 255, 255, 255),
);

final theme = ThemeData(
  textTheme: textTheme,
  primaryColor: Color(0xFF00819B),
  scaffoldBackgroundColor: Color(0xff00111B),
  canvasColor: Color(0xff001B2C),
  iconTheme: IconThemeData(
    color: Colors.white
  )
);