import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../plugins/registro_plugins.dart';
import '../tema/variables_css.dart';
import '../widgets/tarjeta_glass.dart';
import '../widgets/animaciones.dart';
import 'sidebar_controller.dart';

class MarcoConSidebar extends StatelessWidget {
  final String titulo;
  final Widget child;

  const MarcoConSidebar({
    super.key,
    required this.titulo,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final vars = Theme.of(context).extension<VariablesCSS>()!;
    final colorTexto = Theme.of(context).colorScheme.onSurface.withOpacity(0.9);
    final ctrl = context.watch<SidebarController>();
    final ancho = ctrl.colapsado ? 76.0 : 280.0;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface.withOpacity(0.95),
      body: Row(
        children: [
          // SIDEBAR
          ConstrainedBox(
            constraints: BoxConstraints.tightFor(width: ancho),
            child: Container(
              margin: const EdgeInsets.all(12),
              child: TarjetaGlass(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header + botón de colapso
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: vars.colorNeon,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: vars.colorNeon.withOpacity(0.85),
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                )
                              ],
                            ),
                          ),
                          if (!ctrl.colapsado) ...[
                            const SizedBox(width: 10),
                            Text(
                              'SALUMINA ERP',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: colorTexto,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                          const Spacer(),
                          IconButton(
                            tooltip: ctrl.colapsado ? 'Expandir' : 'Colapsar',
                            onPressed: () => context.read<SidebarController>().toggle(),
                            icon: Icon(
                              ctrl.colapsado ? Icons.chevron_right : Icons.chevron_left,
                              size: 20,
                              color: colorTexto,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Divider(height: 1),

                      // Menú dinámico por plugins
                      const SizedBox(height: 10),
                      const Expanded(child: _ListaMenuPlugins()),

                      // Footer
                      if (!ctrl.colapsado)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            'v1.0.0',
                            style: TextStyle(fontSize: 12, color: colorTexto.withOpacity(0.6)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // CONTENIDO
          Expanded(
            child: Column(
              children: [
                // barra superior
                Container(
                  height: 64,
                  margin: const EdgeInsets.only(top: 12, right: 12, left: 0, bottom: 8),
                  child: TarjetaGlass(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Text(
                            titulo,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: colorTexto),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ),
                ),

                // contenido principal
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12, bottom: 12),
                    child: TarjetaGlass(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: child,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ListaMenuPlugins extends StatelessWidget {
  const _ListaMenuPlugins();

  @override
  Widget build(BuildContext context) {
    final registro = context.watch<RegistroPlugins>();
    final state = GoRouterState.of(context);
    final loc = state.uri.toString();
    final ctrl = context.watch<SidebarController>();
    final contadores = context.watch<ContadoresSidebar>();

    final items = <_EntradaSidebar>[];
    for (final p in registro.pluginsActivos) {
      for (final m in p.registrarMenu()) {
        items.add(_EntradaSidebar(etiqueta: m.etiqueta, ruta: m.ruta, icono: m.icono));
      }
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 6),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final e = items[i];
        final activo = _seleccionado(loc, e.ruta);
        final badge = contadores.de(e.ruta);
        final tile = HoverElevacion(
          child: _ItemSidebar(
            etiqueta: e.etiqueta,
            ruta: e.ruta,
            icono: e.icono,
            activo: activo,
            contador: badge,
            colapsado: ctrl.colapsado,
          ),
        );

        // Tooltips sólo cuando está colapsado
        if (ctrl.colapsado) {
          return Tooltip(message: e.etiqueta, waitDuration: const Duration(milliseconds: 300), child: tile);
        }
        return tile;
      },
    );
  }

  bool _seleccionado(String actual, String rutaItem) {
    return actual == rutaItem || (rutaItem != '/' && actual.startsWith(rutaItem));
  }
}

class _ItemSidebar extends StatelessWidget {
  final String etiqueta;
  final String ruta;
  final String icono;
  final bool activo;
  final int contador;
  final bool colapsado;

  const _ItemSidebar({
    required this.etiqueta,
    required this.ruta,
    required this.icono,
    required this.activo,
    required this.contador,
    required this.colapsado,
  });

  @override
  Widget build(BuildContext context) {
    final vars = Theme.of(context).extension<VariablesCSS>()!;
    final router = GoRouter.of(context);

    final bg = activo ? vars.colorPrimario.withOpacity(0.08) : Colors.transparent;
    final borde = activo ? vars.colorPrimario.withOpacity(0.45) : Colors.transparent;
    final texto = Theme.of(context).colorScheme.onSurface.withOpacity(activo ? 0.95 : 0.8);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => router.go(ruta),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borde),
          ),
          child: Row(
            children: [
              Icon(_iconoDe(icono), size: 20, color: texto),
              if (!colapsado) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    etiqueta,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: texto, fontWeight: activo ? FontWeight.w600 : FontWeight.w500),
                  ),
                ),
                if (contador > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: vars.colorNeon.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: vars.colorNeon.withOpacity(0.6)),
                    ),
                    child: Text('$contador', style: TextStyle(fontSize: 12, color: texto)),
                  ),
              ] else ...[
                // colapsado: badge como punto
                if (contador > 0)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(left: 8),
                    decoration: BoxDecoration(
                      color: vars.colorNeon,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: vars.colorNeon.withOpacity(0.9), blurRadius: 10, spreadRadius: 1)],
                    ),
                  ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}

class _EntradaSidebar {
  final String etiqueta;
  final String ruta;
  final String icono;
  _EntradaSidebar({required this.etiqueta, required this.ruta, required this.icono});
}

IconData _iconoDe(String nombre) {
  final n = nombre.trim().toLowerCase();
  switch (n) {
    case 'home':
    case 'dashboard':
      return Icons.dashboard_outlined;
    case 'box':
    case 'inventario':
      return Icons.inventory_2_outlined;
    case 'receipt':
    case 'factura':
      return Icons.receipt_long_outlined;
    case 'bot':
    case 'ai':
      return Icons.smart_toy_outlined;
    case 'settings':
      return Icons.settings_outlined;
    case 'report':
      return Icons.insert_chart_outlined;
    case 'users':
      return Icons.group_outlined;
    case 'cart':
      return Icons.shopping_cart_outlined;
    case 'warehouse':
      return Icons.warehouse_outlined;
    default:
      return Icons.circle_outlined;
  }
}
