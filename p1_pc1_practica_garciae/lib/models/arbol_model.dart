class Arbol {
  final String tipo;
  final double precioUnitario;
  final double descuento100a300;
  final double descuento300Mas;

  Arbol({
    required this.tipo,
    required this.precioUnitario,
    required this.descuento100a300,
    required this.descuento300Mas,
  });
}

final List<Arbol> listaArboles = [
  Arbol(
    tipo: 'Palto',
    precioUnitario: 1.20,
    descuento100a300: 0.10,
    descuento300Mas: 0.18,
  ),
  Arbol(
    tipo: 'Limón',
    precioUnitario: 1.00,
    descuento100a300: 0.125,
    descuento300Mas: 0.20,
  ),
  Arbol(
    tipo: 'Chirimoyo',
    precioUnitario: 0.98,
    descuento100a300: 0.145,
    descuento300Mas: 0.19,
  ),
];
