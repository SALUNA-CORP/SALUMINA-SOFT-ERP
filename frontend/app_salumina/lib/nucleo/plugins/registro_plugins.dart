import 'package:flutter/foundation.dart';
import 'plugin_erp.dart';

/// Registro de plugins y su estado de activación.
class RegistroPlugins extends ChangeNotifier {
  final Map<String, PluginERP> _plugins = {};
  final Map<String, bool> _estado = {};

  List<PluginERP> get plugins => _plugins.values.toList();
  List<PluginERP> get pluginsActivos =>
      _plugins.values.where((p) => p.activado.value).toList();

  void registrar(PluginERP plugin) {
    if (_plugins.containsKey(plugin.id)) return;
    _plugins[plugin.id] = plugin;
    _estado[plugin.id] = plugin.activado.value;
    plugin.activado.addListener(() {
      _estado[plugin.id] = plugin.activado.value;
      notifyListeners();
    });
    notifyListeners();
  }

  void setActivado(String id, bool value) {
    final p = _plugins[id];
    if (p == null) return;
    p.activado.value = value;
    // TODO: Persistir en Supabase (tabla plugins_activos)
  }

  bool activado(String id) => _estado[id] ?? false;
}
