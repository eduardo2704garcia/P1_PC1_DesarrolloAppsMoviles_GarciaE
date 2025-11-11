import 'package:flutter/material.dart';
import 'tipografia.dart';

class TemaGeneral {
  static const Color colorFondo = Color(0xFFF0E491);
  static const Color colorPrimario = Color(0xFFBBC863);
  static const Color colorSecundario = Color(0xFF658C58);
  static const Color colorTexto = Color(0xFF31694E);

  static ThemeData tema = ThemeData(
    scaffoldBackgroundColor: colorFondo,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colorPrimario,
      primary: colorPrimario,
      secondary: colorSecundario,
    ),
    textTheme: Tipografia.textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: colorPrimario,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      filled: true,
      fillColor: Colors.white,
      labelStyle: TextStyle(color: colorTexto),
    ),
  );
}
