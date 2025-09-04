import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import '../../nucleo/plugins/plugin_erp.dart';
import 'paginas/lista_productos_page.dart';
import 'paginas/nuevo_producto_page.dart';

class InventarioPlugin implements PluginERP {
  @override
  final String id = 'inventario';
  @override
  final String nombre = 'Inventario';
  @override
  final String version = '1.0.0';

  @override
  final ValueNotifier<bool> activado = ValueNotifier<bool>(true);

  @override
  Future<void> inicializar() async {}

  @override
  List<MenuEntrada> registrarMenu() => [
    MenuEntrada(etiqueta: 'Productos', ruta: '/inventario', icono: 'box'),
  ];

  @override
  List<String> registrarPermisos() => ['inventario.ver', 'inventario.editar'];

  @override
  Map<String, WidgetBuilder> registrarRutas() => {
    '/inventario': (_) => const ListaProductosPage(),
    '/inventario/nuevo': (_) => const NuevoProductoPage(),
  };
}
