import 'package:flutter/material.dart';
import '../../Controlador/cliente_controller.dart';

class FormularioCliente extends StatefulWidget {
  final ClienteController controller;
  final VoidCallback onClienteAgregado;

  const FormularioCliente({
    super.key,
    required this.controller,
    required this.onClienteAgregado,
  });

  @override
  State<FormularioCliente> createState() => _FormularioClienteState();
}

class _FormularioClienteState extends State<FormularioCliente> {
  final saldoCtrl = TextEditingController();
  final comprasCtrl = TextEditingController();
  final pagoCtrl = TextEditingController();

  void _mostrarAlerta(String titulo, String mensaje, {bool exito = false}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo,
            style: TextStyle(
                color: exito ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold)),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  void _calcularCliente() {
    final saldo = double.tryParse(saldoCtrl.text) ?? -1;
    final compras = double.tryParse(comprasCtrl.text) ?? -1;
    final pago = double.tryParse(pagoCtrl.text) ?? -1;

    if (saldo < 0 || compras < 0 || pago < 0) {
      _mostrarAlerta("Error", "Ingrese Valores positivos.");
      return;
    }

    widget.controller.agregarCliente(saldo, compras, pago);
    widget.onClienteAgregado(); 

    _mostrarAlerta("Éxito", "Cliente agregado y calculado correctamente.",
        exito: true);

    saldoCtrl.clear();
    comprasCtrl.clear();
    pagoCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.9),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: saldoCtrl,
              decoration: const InputDecoration(labelText: "Saldo anterior"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: comprasCtrl,
              decoration: const InputDecoration(labelText: "Monto de compras"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: pagoCtrl,
              decoration: const InputDecoration(labelText: "Pago anterior"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _calcularCliente,
              icon: const Icon(Icons.calculate),
              label: const Text("Calcular cliente"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
