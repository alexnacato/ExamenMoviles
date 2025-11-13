import '../Modelo/cliente_model.dart';

class ClienteController {
  final List<ClienteModel> clientes = [];

  void agregarCliente(double saldoAnterior, double compras, double pagoAnterior) {
    final cliente = ClienteModel(
      saldoAnterior: saldoAnterior,
      compras: compras,
      pagoAnterior: pagoAnterior,
    );

    cliente.calcularSaldoActual();
    cliente.calcularPagos();
    cliente.calcularInteres();

    clientes.add(cliente);
  }

  double calcularTotalIntereses() {
    return clientes.fold(0, (suma, c) => suma + c.totalIntereses);
  }
}
