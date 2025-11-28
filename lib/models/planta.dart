class Planta {
  final String nombre;
  final String nombreCientifico;
  final String descripcion;
  final String imagen;
  final String cuidados;

  Planta({
    required this.nombre,
    required this.nombreCientifico,
    required this.descripcion,
    required this.imagen,
    required this.cuidados,
  });

  // Factory constructor para crear un objeto Planta desde JSON
  factory Planta.fromJson(Map<String, dynamic> json) {
    return Planta(
      nombre: json['nombre'] as String,
      nombreCientifico: json['nombre_cientifico'] as String,
      descripcion: json['descripcion'] as String,
      imagen: json['imagen'] as String,
      cuidados: json['cuidados'] as String,
    );
  }

  // Método para convertir el objeto Planta a JSON
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'nombre_cientifico': nombreCientifico,
      'descripcion': descripcion,
      'imagen': imagen,
      'cuidados': cuidados,
    };
  }
}
