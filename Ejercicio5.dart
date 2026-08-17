import 'dart:math';

abstract class Figura {
  double calcularArea();
}

class Rectangulo extends Figura {
  final double base;
  final double altura;

  Rectangulo({
    required this.base,
    required this.altura,
  });

  @override
  double calcularArea() {
    return base * altura;
  }
}

class Circulo extends Figura {
  final double radio;

  Circulo({
    required this.radio,
  });

  @override
  double calcularArea() {
    return pi * radio * radio;
  }
}

void main() {
  List<Figura> figuras = [
    Rectangulo(base: 5, altura: 4),
    Circulo(radio: 3),
    Rectangulo(base: 8, altura: 2),
    Circulo(radio: 5),
  ];

  for (var figura in figuras) {
    print("Área: ${figura.calcularArea().toStringAsFixed(2)}");
  }
}