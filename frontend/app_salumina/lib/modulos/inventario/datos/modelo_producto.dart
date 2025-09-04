class Producto {
  final String id;
  final String nombre;
  final double precio;
  final int stock;

  Producto({required this.id, required this.nombre, required this.precio, required this.stock});

  factory Producto.desdeJson(Map<String, dynamic> j) => Producto(
    id: j['id'], nombre: j['nombre'], precio: (j['precio'] as num).toDouble(), stock: j['stock'] ?? 0);

  Map<String, dynamic> aJson() => {'id': id, 'nombre': nombre, 'precio': precio, 'stock': stock};
}
