import 'package:flutter/foundation.dart';
import '../datos/modelo_producto.dart';
import '../datos/repositorio_inventario.dart';

class EstadoInventario extends ChangeNotifier {
  final RepositorioInventario repo;
  EstadoInventario(this.repo);

  List<Producto> _productos = [];
  bool cargando = false;
  String? error;

  List<Producto> get productos => _productos;

  Future<void> cargar() async {
    try {
      cargando = true; error = null; notifyListeners();
      _productos = await repo.listarProductos();
    } catch (e) {
      error = 'Error cargando inventario: $e';
    } finally {
      cargando = false; notifyListeners();
    }
  }

  Future<void> crear(Producto p) async {
    try {
      await repo.crearProducto(p);
      _productos.add(p);
      notifyListeners();
    } catch (e) {
      error = 'No fue posible guardar el producto';
      notifyListeners();
    }
  }
}
