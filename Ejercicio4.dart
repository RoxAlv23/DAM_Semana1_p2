class Cuenta {
  final String titular;
  double _saldo;

  Cuenta({
    required this.titular,
    required double saldoInicial,
  }) : _saldo = saldoInicial;

  double get saldo => _saldo;

  void depositar(double cantidad) {
    if (cantidad > 0) {
      _saldo += cantidad;
      print("Depósito realizado.");
    } else {
      print("La cantidad debe ser positiva.");
    }
  }

  void retirar(double cantidad) {
    if (cantidad <= 0) {
      print("La cantidad debe ser positiva.");
    } else if (cantidad > _saldo) {
      print("Fondos insuficientes.");
    } else {
      _saldo -= cantidad;
      print("Retiro realizado.");
    }
  }
}

void main() {
  Cuenta cuenta = Cuenta(
    titular: "Carlos López",
    saldoInicial: 500.00,
  );

  print("Titular: ${cuenta.titular}");
  print("Saldo inicial: \$${cuenta.saldo.toStringAsFixed(2)}");

  cuenta.depositar(200);
  cuenta.retirar(100);
  cuenta.retirar(700);

  print("Saldo final: \$${cuenta.saldo.toStringAsFixed(2)}");
}