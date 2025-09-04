import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import '../../nucleo/plugins/plugin_erp.dart';
import 'paginas/dashboard_page.dart';
import 'paginas/gestor_plugins_page.dart';

class CorePlugin implements PluginERP {
  @override
  final String id = 'core';
  @override
  final String nombre = 'Core';
  @override
  final String version = '1.0.0';
  @override
  final ValueNotifier<bool> activado = ValueNotifier<bool>(true);

  @override
  Future<void> inicializar() async {}

  @override
  List<MenuEntrada> registrarMenu() => [
    MenuEntrada(etiqueta: 'Dashboard', ruta: '/'),
    MenuEntrada(etiqueta: 'Plugins', ruta: '/plugins'),
  ];

  @override
  List<String> registrarPermisos() => ['admin'];

  @override
  Map<String, WidgetBuilder> registrarRutas() => {
    '/': (_) => const DashboardPage(),
    '/plugins': (_) => const GestorPluginsPage(),
  };
}
