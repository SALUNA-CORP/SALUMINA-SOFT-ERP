import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../nucleo/ui/layout_futurista.dart';
import '../estado/estado_soporte.dart';

class ListaTicketsPage extends StatefulWidget {
  const ListaTicketsPage({super.key});
  @override
  State<ListaTicketsPage> createState() => _ListaTicketsPageState();
}

class _ListaTicketsPageState extends State<ListaTicketsPage> {
  @override
  void initState() {
    super.initState();
    // cargar después del primer frame para asegurar que el provider exista
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<EstadoSoporte>(context, listen: false).cargar(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MarcoConSidebar(
      titulo: 'Soporte — Tickets',
      child: Consumer<EstadoSoporte>(
        builder: (_, estado, __) {
          if (estado.cargando) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    DropdownButton<String>(
                      value: estado.filtro,
                      items: const [
                        DropdownMenuItem(value: 'abierto', child: Text('Abiertos')),
                        DropdownMenuItem(value: 'en_progreso', child: Text('En progreso')),
                        DropdownMenuItem(value: 'cerrado', child: Text('Cerrados')),
                        DropdownMenuItem(value: '', child: Text('Todos')),
                      ],
                      onChanged: (v) {
                        estado.filtro = v ?? '';
                        estado.cargar(context);
                      },
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: () => context.push('/soporte/nuevo'),
                      icon: const Icon(Icons.add),
                      label: const Text('Nuevo Ticket'),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: estado.tickets.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final t = estado.tickets[i];
                    final chipColor = t.estado == 'abierto'
                        ? Colors.redAccent.withOpacity(0.15)
                        : t.estado == 'en_progreso'
                            ? Colors.amber.withOpacity(0.15)
                            : Colors.greenAccent.withOpacity(0.15);
                    return ListTile(
                      title: Text(t.titulo, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${t.prioridad.toUpperCase()} • ${t.estado} • ${t.creadoEn.toLocal()}'),
                      trailing: PopupMenuButton<String>(
                        onSelected: (v) => context.read<EstadoSoporte>().cambiarEstado(context, t.id, v),
                        itemBuilder: (_) => const [
                          PopupMenuItem(value: 'abierto', child: Text('Marcar Abierto')),
                          PopupMenuItem(value: 'en_progreso', child: Text('Marcar En progreso')),
                          PopupMenuItem(value: 'cerrado', child: Text('Marcar Cerrado')),
                        ],
                      ),
                      leading: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: chipColor, borderRadius: BorderRadius.circular(999)),
                        child: Text(t.estado),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
