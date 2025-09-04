import 'package:supabase_flutter/supabase_flutter.dart';
import 'modelo_ticket.dart';

class RepositorioSoporte {
  final SupabaseClient sb;
  RepositorioSoporte(this.sb);

  /// Lista tickets aplicando filtros ANTES del order (compatible con supabase v2).
  Future<List<Ticket>> listar({String filtroEstado = 'abierto'}) async {
    var query = sb.from('tickets_soporte').select('*');

    if (filtroEstado.isNotEmpty) {
      query = query.eq('estado', filtroEstado);
    }

    final rows = await query.order('created_at', ascending: false);
    final lista = (rows as List).cast<Map<String, dynamic>>();
    return lista.map(Ticket.desdeJson).toList();
  }

  /// Crea un ticket y retorna el registro insertado.
  Future<Ticket> crear({
    required String empresaId,
    required String uid,
    required String titulo,
    required String descripcion,
    String prioridad = 'media',
  }) async {
    final row = await sb
        .from('tickets_soporte')
        .insert({
          'empresa_id': empresaId,
          'titulo': titulo,
          'descripcion': descripcion,
          'estado': 'abierto',
          'prioridad': prioridad,
          'creado_por': uid,
        })
        .select()
        .single();

    return Ticket.desdeJson(row as Map<String, dynamic>);
  }

  /// Cambia el estado de un ticket.
  Future<void> cambiarEstado(String id, String nuevo) async {
    await sb.from('tickets_soporte').update({'estado': nuevo}).eq('id', id);
  }

  /// Conteo simple de tickets 'abierto'. Para grandes volúmenes, crea una RPC.
  Future<int> contarAbiertos() async {
    final rows = await sb
        .from('tickets_soporte')
        .select('id')
        .eq('estado', 'abierto');
    return (rows as List).length;
  }
}
