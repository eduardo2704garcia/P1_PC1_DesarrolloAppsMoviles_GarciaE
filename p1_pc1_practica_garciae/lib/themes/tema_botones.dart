import 'package:flutter/material.dart';
import 'tema_general.dart';

class TemaBotones {
  static ButtonStyle botonPrincipal = ElevatedButton.styleFrom(
    backgroundColor: TemaGeneral.colorSecundario,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    elevation: 3,
  );

  static ButtonStyle botonSecundario = OutlinedButton.styleFrom(
    foregroundColor: TemaGeneral.colorTexto,
    side: BorderSide(color: TemaGeneral.colorTexto, width: 2),
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    textStyle: const TextStyle(fontSize: 15),
  );
}
