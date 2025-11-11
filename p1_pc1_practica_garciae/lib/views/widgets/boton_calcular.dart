import 'package:flutter/material.dart';
import '../../themes/tema_botones.dart';

class BotonCalcular extends StatelessWidget {
  final VoidCallback onPressed;
  const BotonCalcular({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: TemaBotones.botonPrincipal,
      child: const Text('Calcular Total'),
    );
  }
}
