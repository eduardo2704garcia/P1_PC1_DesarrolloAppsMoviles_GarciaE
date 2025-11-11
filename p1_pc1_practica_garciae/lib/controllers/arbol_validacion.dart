class ArbolValidacion {
  static String? validarCantidades(Map<String, String> campos) {
    bool hayValorPositivo = false;

    for (var entry in campos.entries) {
      final tipo = entry.key;
      final texto = entry.value.trim();

      if (texto.isEmpty) {
        return 'El campo de $tipo no puede estar vacío.';
      }

      final cantidad = int.tryParse(texto);
      if (cantidad == null || cantidad < 0) {
        return 'Ingrese una cantidad válida para $tipo.';
      }

      if (cantidad > 0) {
        hayValorPositivo = true;
      }
    }

    if (!hayValorPositivo) {
      return 'Debe ingresar al menos una cantidad mayor que 0.';
    }
    return null;
  }
}
