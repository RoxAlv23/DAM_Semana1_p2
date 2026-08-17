void main() {
  // Lista de ventas
  List<double> ventas = [25.50, 60.00, 80.25, 45.75, 100.00];

  double total = ventas.fold(0.0, (suma, venta) => suma + venta);

  double promedio = total / ventas.length;

  double mayor = ventas.reduce((a, b) => a > b ? a : b);

  // Crear una nueva lista con ventas mayores a $50
  List<double> ventasMayores = ventas.where((venta) => venta > 50).toList();

  // Mostrar resultados
  print("Ventas: $ventas");
  print("Total: \$${total.toStringAsFixed(2)}");
  print("Promedio: \$${promedio.toStringAsFixed(2)}");
  print("Venta mayor: \$${mayor.toStringAsFixed(2)}");
  print("Ventas mayores a \$50: $ventasMayores");
}