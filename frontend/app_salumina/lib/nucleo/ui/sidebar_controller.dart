import 'package:flutter/foundation.dart';

/// Controla si el sidebar está colapsado o expandido.
class SidebarController extends ChangeNotifier {
  bool _colapsado = false;
  bool get colapsado => _colapsado;

  void toggle() {
    _colapsado = !_colapsado;
    notifyListeners();
  }

  void set(bool v) {
    if (_colapsado == v) return;
    _colapsado = v;
    notifyListeners();
  }
}

/// Contadores (badges) por ruta. Ej: {'/soporte': 3}
class ContadoresSidebar extends ChangeNotifier {
  final Map<String, int> _contadores = {};
  Map<String, int> get contadores => Map.unmodifiable(_contadores);

  int de(String ruta) => _contadores[ruta] ?? 0;

  void setContador(String ruta, int valor) {
    _contadores[ruta] = valor;
    notifyListeners();
  }

  void limpiar(String ruta) {
    _contadores.remove(ruta);
    notifyListeners();
  }
}
