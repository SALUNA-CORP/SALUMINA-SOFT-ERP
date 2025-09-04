import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import '../../nucleo/plugins/plugin_erp.dart';
import 'paginas/emitir_factura_page.dart';

class FacturacionPlugin implements PluginERP {
  @override
  final String id = 'facturacion';
  @override
  final String nombre = 'Facturación';
  @override
  final String version = '1.0.0';
  @override
  final ValueNotifier<bool> activado = ValueNotifier<bool>(true);

  @override
  Future<void> inicializar() async {}

  @override
  List<MenuEntrada> registrarMenu() => [
    MenuEntrada(etiqueta: 'Emitir Factura', ruta: '/facturacion/emitir', icono: 'receipt'),
  ];

  @override
  List<String> registrarPermisos() => ['facturacion.emitir', 'facturacion.ver'];

  @override
  Map<String, WidgetBuilder> registrarRutas() => {
    '/facturacion/emitir': (_) => const EmitirFacturaPage(),
  };
}
