import 'package:flutter/material.dart';
import '../../themes/tipografia.dart';
import '../../themes/tema_general.dart';

class ResultadoPage extends StatelessWidget {
  final Map<String, Map<String, double>> detalles;
  final double totalConIva;

  const ResultadoPage({
    super.key,
    required this.detalles,
    required this.totalConIva,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado de la compra'),
        backgroundColor: TemaGeneral.colorPrimario,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Detalle por árbol', style: Tipografia.titulo),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: detalles.entries.map((entry) {
                  final tipo = entry.key;
                  final sinIva = entry.value['sinIva'] ?? 0.0;
                  final conIva = entry.value['conIva'] ?? 0.0;
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(tipo, style: Tipografia.subtitulo),
                      subtitle: Text(
                        'Sin IVA: \$${sinIva.toStringAsFixed(2)}\nCon IVA: \$${conIva.toStringAsFixed(2)}',
                        style: Tipografia.cuerpo,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'TOTAL CON IVA: \$${totalConIva.toStringAsFixed(2)}',
                style: Tipografia.titulo.copyWith(
                  color: TemaGeneral.colorTexto,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: TemaGeneral.colorSecundario,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
