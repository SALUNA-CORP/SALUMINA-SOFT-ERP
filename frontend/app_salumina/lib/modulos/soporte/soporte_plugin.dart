import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import '../../nucleo/plugins/plugin_erp.dart';
import 'paginas/lista_tickets_page.dart';
import 'paginas/nuevo_ticket_page.dart';

class SoportePlugin implements PluginERP {
  @override
  final String id = 'soporte';
  @override
  final String nombre = 'Soporte';
  @override
  final String version = '1.0.0';
  @override
  final ValueNotifier<bool> activado = ValueNotifier<bool>(true);

  @override
  Future<void> inicializar() async {}

  @override
  List<MenuEntrada> registrarMenu() => [
    MenuEntrada(etiqueta: 'Tickets', ruta: '/soporte', icono: 'report'),
  ];

  @override
  List<String> registrarPermisos() => ['soporte.ver', 'soporte.crear'];

  @override
  Map<String, WidgetBuilder> registrarRutas() => {
    '/soporte': (_) => const ListaTicketsPage(),
    '/soporte/nuevo': (_) => const NuevoTicketPage(),
  };
}
