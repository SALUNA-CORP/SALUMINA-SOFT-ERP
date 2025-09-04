import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../nucleo/ui/layout_futurista.dart';
import '../estado/estado_inventario.dart';

class ListaProductosPage extends StatelessWidget {
  const ListaProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final estado = context.watch<EstadoInventario>();
    return MarcoConSidebar(
      titulo: 'Inventario — Productos',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: estado.cargando
              ? const Center(child: CircularProgressIndicator())
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (_, i) {
                    final p = estado.productos[i];
                    return ListTile(
                      title: Text(p.nombre),
                      subtitle: Text('Stock: ${p.stock} — \$${p.precio.toStringAsFixed(2)}'),
                      trailing: const Icon(Icons.chevron_right),
                    );
                  },
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemCount: estado.productos.length,
                ),
        ),
      ),
    );
  }
}
