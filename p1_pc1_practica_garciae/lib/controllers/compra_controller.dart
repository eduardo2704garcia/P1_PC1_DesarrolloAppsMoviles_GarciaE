class CompraController {
  static const double iva = 0.15;

  final Map<String, double> preciosUnitarios = {
    'Palto': 1.20,
    'Limón': 1.00,
    'Chirimoyo': 0.98,
  };

  //general con iva
  double calcularTotal(Map<String, int> cantidades) {
    double total = 0.0;
    cantidades.forEach((tipo, cantidad) {
      final precio = preciosUnitarios[tipo] ?? 0.0;
      total += (precio * cantidad);
    });
    return total * (1 + iva);
  }

  //subtotales con y sin iva
  Map<String, Map<String, double>> calcularDetalles(
    Map<String, int> cantidades,
  ) {
    final detalles = <String, Map<String, double>>{};
    cantidades.forEach((tipo, cantidad) {
      final precio = preciosUnitarios[tipo] ?? 0.0;
      final subtotal = precio * cantidad;
      final subtotalConIva = subtotal * (1 + iva);
      detalles[tipo] = {'sinIva': subtotal, 'conIva': subtotalConIva};
    });
    return detalles;
  }
}
