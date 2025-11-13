import 'package:flutter/material.dart';
import '../../Controlador/cliente_controller.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final ClienteController controller = ClienteController();

 
  final TextEditingController saldoCtrl = TextEditingController();
  final TextEditingController comprasCtrl = TextEditingController();
  final TextEditingController pagoCtrl = TextEditingController();

  void agregarCliente() {
    final saldoAnterior = double.tryParse(saldoCtrl.text) ?? 0;
    final compras = double.tryParse(comprasCtrl.text) ?? 0;
    final pagoAnterior = double.tryParse(pagoCtrl.text) ?? 0;

    controller.agregarCliente(saldoAnterior, compras, pagoAnterior);

   
    saldoCtrl.clear();
    comprasCtrl.clear();
    pagoCtrl.clear();

    setState(() {}); 

    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cliente agregado correctamente")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Banco Bandido de Peluche"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.blue[50],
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
              decoration: const InputDecoration(labelText: "Compras"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: pagoCtrl,
              decoration: const InputDecoration(labelText: "Pago anterior"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: agregarCliente,
              child: const Text("Agregar Cliente"),
            ),
            const SizedBox(height: 20),

            // LISTA DE CLIENTES
            Expanded(
              child: controller.clientes.isEmpty
                  ? const Center(child: Text("No hay clientes todavía"))
                  : ListView.builder(
                      itemCount: controller.clientes.length,
                      itemBuilder: (context, i) {
                        final c = controller.clientes[i];
                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(
                                "Cliente ${i + 1} — Saldo: \$${c.saldoActual.toStringAsFixed(2)}"),
                            subtitle: Text(
                              "Pago mínimo: \$${c.pagoMinimo.toStringAsFixed(2)}\n"
                              "Pago total: \$${c.pagoTotal.toStringAsFixed(2)}\n"
                              "Interés: \$${c.interes.toStringAsFixed(2)} | Multa: \$${c.multa.toStringAsFixed(2)}",
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // TOTAL DE INTERESES
            const SizedBox(height: 12),
            Text(
              "Total intereses: \$${controller.calcularTotalIntereses().toStringAsFixed(2)}",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
