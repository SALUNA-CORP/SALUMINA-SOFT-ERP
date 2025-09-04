import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import '../../nucleo/plugins/plugin_erp.dart';
import 'paginas/chat_ia_page.dart';

class AsistenteIAPlugin implements PluginERP {
  @override
  final String id = 'asistente_ia';
  @override
  final String nombre = 'Asistente IA';
  @override
  final String version = '1.0.0';
  @override
  final ValueNotifier<bool> activado = ValueNotifier<bool>(true);

  @override
  Future<void> inicializar() async {}

  @override
  List<MenuEntrada> registrarMenu() => [
    MenuEntrada(etiqueta: 'Chat IA', ruta: '/ia/chat', icono: 'bot'),
  ];

  @override
  List<String> registrarPermisos() => ['ia.usar'];

  @override
  Map<String, WidgetBuilder> registrarRutas() => {
    '/ia/chat': (_) => const ChatIAPage(),
  };
}
