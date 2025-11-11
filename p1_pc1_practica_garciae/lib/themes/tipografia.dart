import 'package:flutter/material.dart';
import 'tema_general.dart';

class Tipografia {
  static const TextStyle titulo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: TemaGeneral.colorTexto,
  );

  static const TextStyle subtitulo = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: TemaGeneral.colorSecundario,
  );

  static const TextStyle cuerpo = TextStyle(
    fontSize: 16,
    color: TemaGeneral.colorTexto,
  );

  static TextTheme textTheme = const TextTheme(
    titleLarge: titulo,
    titleMedium: subtitulo,
    bodyMedium: cuerpo,
  );
}
