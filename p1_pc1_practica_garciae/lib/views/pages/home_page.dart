import 'package:flutter/material.dart';
import '../../controllers/compra_controller.dart';
import '../../controllers/arbol_validacion.dart';
import '../widgets/boton_calcular.dart';
import '../../themes/tipografia.dart';
import 'resultado_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<String, TextEditingController> _controllers = {
    'Palto': TextEditingController(),
    'Limón': TextEditingController(),
    'Chirimoyo': TextEditingController(),
  };

  void calcular() {
    final campos = {
      for (var tipo in _controllers.keys) tipo: _controllers[tipo]!.text,
    };

    final mensajeError = ArbolValidacion.validarCantidades(campos);
    if (mensajeError != null) {
      mostrarMensaje(mensajeError);
      return;
    }

    final cantidades = {
      for (var tipo in campos.keys) tipo: int.parse(campos[tipo]!.trim()),
    };

    final controller = CompraController();
    final detalles = controller.calcularDetalles(cantidades);
    final total = controller.calcularTotal(cantidades);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ResultadoPage(detalles: detalles, totalConIva: total),
      ),
    );
  }

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compra de Árboles')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ingrese las cantidades de árboles',
              style: Tipografia.subtitulo,
            ),
            const SizedBox(height: 20),
            ..._controllers.keys.map(
              (tipo) => Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: TextField(
                  controller: _controllers[tipo],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Cantidad de $tipo',
                    prefixIcon: const Icon(Icons.nature),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(child: BotonCalcular(onPressed: calcular)),
          ],
        ),
      ),
    );
  }
}
