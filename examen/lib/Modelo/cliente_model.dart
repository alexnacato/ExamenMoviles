class ClienteModel {
  double saldoAnterior;
  double compras;
  double pagoAnterior;
  double saldoActual = 0;
  double pagoMinimo = 0;
  double pagoTotal = 0;
  double interes = 0;
  double multa = 0;

  ClienteModel({
    required this.saldoAnterior,
    required this.compras,
    required this.pagoAnterior,
  });

  void calcularSaldoActual() {
    saldoActual = saldoAnterior + compras - pagoAnterior;
  }

  void calcularPagos() {
    pagoMinimo = saldoActual * 0.15;
    pagoTotal = saldoActual * 0.85;
  }

  void calcularInteres() {
    if (pagoAnterior < pagoMinimo) {
      interes = saldoActual * 0.12;
      multa = 200;
      saldoActual += interes + multa;
    } else {
      interes = 0;
      multa = 0;
    }
  }

  double get totalIntereses => interes + multa;
}
