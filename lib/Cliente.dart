class Cliente {
  final int? id;
  final String nombre;
  final String dia;

  Cliente({this.id, required this.nombre, required this.dia});

  Map<String, dynamic> toMap() {
    final map = {
      'nombre': nombre,
      'dia': dia,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory Cliente.fromMap(Map<String, dynamic> map) {
    return Cliente(
      id: map['id'],
      nombre: map['nombre'],
      dia: map['dia'],
    );
  }
}

