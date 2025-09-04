import 'package:flutter/widgets.dart';

/// Contrato que debe implementar todo plugin del ERP.
abstract class PluginERP {
  String get id;
  String get nombre;
  String get version;

  /// Rutas aportadas por el plugin
  Map<String, WidgetBuilder> registrarRutas();

  /// Entradas de menú: etiqueta y ruta
  List<MenuEntrada> registrarMenu();

  /// Permisos (roles/capacidades) que usa el plugin
  List<String> registrarPermisos();

  /// Hook de inicialización
  Future<void> inicializar();

  /// Estado de activación (UI/gestor de plugins)
  ValueNotifier<bool> get activado;
}

class MenuEntrada {
  final String etiqueta;
  final String ruta;
  final String icono;
  MenuEntrada({required this.etiqueta, required this.ruta, this.icono = "box"});
}
