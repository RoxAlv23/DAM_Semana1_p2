void main() {
  List<Map<String, dynamic>> productos = [
    {
      "nombre": "Teclado",
      "precio": 25.50,
      "stock": 8
    },
    {
      "nombre": "Mouse",
      "precio": 15.00,
      "stock": 0
    },
    {
      "nombre": "Monitor",
      "precio": 180.00,
      "stock": 3
    }
  ];

  double valorTotal = 0;

  print("Productos disponibles:");

  for (var producto in productos) {
    String nombre = producto["nombre"] ?? "Sin nombre";
    double precio = producto["precio"] ?? 0.0;
    int stock = producto["stock"] ?? 0;

    if (stock > 0) {
      print("- $nombre (Stock: $stock)");
    }

    valorTotal += precio * stock;
  }

  print("\nValor total del inventario: \$${valorTotal.toStringAsFixed(2)}");
}