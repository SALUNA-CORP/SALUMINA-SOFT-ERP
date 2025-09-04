import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../nucleo/ui/layout_futurista.dart';
import '../estado/estado_soporte.dart';

class NuevoTicketPage extends StatefulWidget {
  const NuevoTicketPage({super.key});
  @override
  State<NuevoTicketPage> createState() => _NuevoTicketPageState();
}

class _NuevoTicketPageState extends State<NuevoTicketPage> {
  final _form = GlobalKey<FormState>();
  final _titulo = TextEditingController();
  final _descripcion = TextEditingController();
  String _prioridad = 'media';

  @override
  Widget build(BuildContext context) {
    return MarcoConSidebar(
      titulo: 'Soporte — Nuevo Ticket',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: ListView(
            children: [
              TextFormField(
                controller: _titulo,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _descripcion,
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _prioridad,
                decoration: const InputDecoration(labelText: 'Prioridad'),
                items: const [
                  DropdownMenuItem(value: 'baja', child: Text('Baja')),
                  DropdownMenuItem(value: 'media', child: Text('Media')),
                  DropdownMenuItem(value: 'alta', child: Text('Alta')),
                ],
                onChanged: (v) => setState(() => _prioridad = v ?? 'media'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  if (!_form.currentState!.validate()) return;
                  final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anon';
                  // TODO: en multi-tenant, obtén empresa_id del JWT/estado de app
                  final empresaId = Supabase.instance.client.auth.currentUser?.userMetadata?['empresa_id']
                      ?? '00000000-0000-0000-0000-000000000000';

                  await Provider.of<EstadoSoporte>(context, listen: false).crear(
                        context,
                        empresaId: empresaId,
                        uid: uid,
                        titulo: _titulo.text.trim(),
                        descripcion: _descripcion.text.trim(),
                        prioridad: _prioridad,
                      );
                  if (mounted) context.pop(); // volver a la lista
                },
                icon: const Icon(Icons.save_outlined),
                label: const Text('Crear Ticket'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
