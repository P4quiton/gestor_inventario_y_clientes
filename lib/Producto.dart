class Producto {
  final int? id;
  final String nombre;
  final double precioVenta;
  final double costo;
  final int cantidadFresco;
  final int cantidadDevuelto;

  Producto({
    this.id,
    required this.nombre,
    required this.precioVenta,
    required this.costo,
    required this.cantidadFresco,
    required this.cantidadDevuelto,
  });

  double get totalFresco => precioVenta * cantidadFresco;
  double get totalDevuelto => costo * cantidadDevuelto;

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] as int?,
      nombre: map['nombre'],
      precioVenta: map['precio_venta'],
      costo: map['costo'],
      cantidadFresco: map['cantidad_fresco'],
      cantidadDevuelto: map['cantidad_devuelto'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'precio_venta': precioVenta,
      'costo': costo,
      'cantidad_fresco': cantidadFresco,
      'cantidad_devuelto': cantidadDevuelto,
    };
  }
}
