import 'package:flutter/material.dart';

class TideColors {
  static const primary =
      Color(0xff4A90E2);

  static const accent =
      Color(0xff6FCF97);

  static const background =
      Color(0xffF7F9FC);

  static const high =
      Colors.red;

  static const medium =
      Colors.orange;

  static const low =
      Colors.green;
}

class TideTheme {
  static ThemeData lightTheme =
      ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor:
        TideColors.background,

    colorScheme:
        ColorScheme.fromSeed(
      seedColor:
          TideColors.primary,
    ),

    appBarTheme: const AppBarTheme(
      centerTitle: false,
      elevation: 0,
    ),
  );

  static ThemeData darkTheme =
      ThemeData.dark(
        useMaterial3: true,
      );
}