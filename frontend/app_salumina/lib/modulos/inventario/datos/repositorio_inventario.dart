import 'dart:convert';
import '../../../nucleo/servicios/cliente_api.dart';
import 'modelo_producto.dart';

class RepositorioInventario {
  final ClienteApi api;
  RepositorioInventario(this.api);

  Future<List<Producto>> listarProductos() async {
    final r = await api.get('/inventario/productos');
    if (r.statusCode != 200) {
      throw Exception('Error al consultar productos: ${r.statusCode}');
    }
    final data = (jsonDecode(r.body) as List).cast<Map<String, dynamic>>();
    return data.map(Producto.desdeJson).toList();
  }

  Future<void> crearProducto(Producto p) async {
    final r = await api.post('/inventario/productos', p.aJson());
    if (r.statusCode != 201) {
      throw Exception('No fue posible crear el producto');
    }
  }
}
