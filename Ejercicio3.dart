class Estudiante {
  final String nombre;
  final String carrera;
  final List<double> notas;

  Estudiante({
    required this.nombre,
    required this.carrera,
    required this.notas,
  });

  double get promedio =>
      notas.fold(0.0, (suma, nota) => suma + nota) / notas.length;

  bool get aprobado => promedio >= 7;

  void agregarNota(double nota) {
    if (nota >= 0 && nota <= 10) {
      notas.add(nota);
    } else {
      print("La nota debe estar entre 0 y 10.");
    }
  }
}

void main() {
  Estudiante estudiante = Estudiante(
    nombre: "Carlos",
    carrera: "Ingeniería en Software",
    notas: [8.5, 7.0, 9.0],
  );

  estudiante.agregarNota(8.0);

  print("Nombre: ${estudiante.nombre}");
  print("Carrera: ${estudiante.carrera}");
  print("Notas: ${estudiante.notas}");
  print("Promedio: ${estudiante.promedio.toStringAsFixed(2)}");
  print(estudiante.aprobado ? "Aprobado" : "Reprobado");
}