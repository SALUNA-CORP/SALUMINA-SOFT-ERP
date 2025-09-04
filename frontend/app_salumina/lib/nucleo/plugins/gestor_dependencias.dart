/// Gestor mínimo de dependencias entre plugins.
class GestorDependencias {
  final Map<String, List<String>> _requiere = {
    "facturacion": ["inventario"],
  };

  List<String> faltantesParaActivar(String id, List<String> activos) {
    final req = _requiere[id] ?? [];
    return req.where((dep) => !activos.contains(dep)).toList();
  }
}
