import 'dart:convert';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value; // ✅ Para Value(...)
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../nucleo/offline/bd_local.dart';
import '../../../nucleo/offline/sincronizador.dart';
import 'modelo_ticket.dart';

/// Modo de escritura remoto: "gateway" o "direct"
const String _modoApi = String.fromEnvironment('API_MODE', defaultValue: 'gateway'); // gateway|direct
const String _gatewayBase = String.fromEnvironment('GATEWAY_BASE', defaultValue: 'http://localhost:8080');
const String _directBase = String.fromEnvironment('SUPABASE_URL', defaultValue: '');

class RepositorioSoporteOffline {
  final SupabaseClient sb;
  final BDLocal bd;
  final SincronizadorCola sync;

  RepositorioSoporteOffline(this.sb, this.bd, this.sync);

  Future<List<Ticket>> listar({String filtroEstado = ''}) async {
    // 1) Locales (siempre visibles)
    final List<TicketsLocale> locales = await bd.listarTicketsLocales();

    final localesTickets = locales.map((t) {
      final String idVisible = (t.idRemoto != null && t.idRemoto!.isNotEmpty)
          ? t.idRemoto!
          : t.idLocal;
      return Ticket(
        id: idVisible,
        titulo: t.titulo,
        descripcion: t.descripcion ?? '',
        estado: t.estado,
        prioridad: t.prioridad,
        creadoPor: t.creadoPor,
        creadoEn: t.creadoEn,
      );
    }).toList();

    // 2) Remotos (si hay red)
    try {
      // ✅ Aplica filtros ANTES de order() (si no, eq ya no existe en el tipo)
      var query = sb.from('tickets_soporte').select('*');
      if (filtroEstado.isNotEmpty) {
        query = query.eq('estado', filtroEstado);
      }
      final remotos = await query.order('created_at', ascending: false);

      final List<Map<String, dynamic>> remList = (remotos is List)
          ? remotos.cast<Map<String, dynamic>>()
          : <Map<String, dynamic>>[];
      final rem = remList.map((j) => Ticket.desdeJson(j)).toList();

      final idsRemotos = rem.map((e) => e.id).toSet();
      final noDuplicadosLocales = localesTickets.where((l) => !idsRemotos.contains(l.id)).toList();
      return [...noDuplicadosLocales, ...rem];
    } catch (_) {
      // sin red → solo locales
      return localesTickets;
    }
  }

  Future<void> crearOffline({
    required String empresaId,
    required String uid,
    required String titulo,
    required String descripcion,
    String prioridad = 'media',
  }) async {
    final idLocal = const Uuid().v4();

    // ✅ En Companion: los campos con default (estado, prioridad) se pasan como Value(...)
    await bd.insertarTicketLocal(
      TicketsLocalesCompanion.insert(
        idLocal: idLocal,      // required → String
        titulo: titulo,        // required → String
        descripcion: Value(descripcion), // optional → Value<String>
        estado: const Value('abierto'),  // default en tabla → Value<String>
        prioridad: Value(prioridad),     // default en tabla → Value<String>
        empresaId: empresaId,  // required → String
        creadoPor: uid,        // required → String
      ),
    );

    final payload = {
      'empresa_id': empresaId,
      'titulo': titulo,
      'descripcion': descripcion,
      'estado': 'abierto',
      'prioridad': prioridad,
      'creado_por': uid,
      'id_local_cliente': idLocal,
    };

    if (_modoApi == 'gateway') {
      await bd.encolar('/api/soporte/tickets', 'POST', payload);
    } else {
      await bd.encolar('/rest/v1/tickets_soporte?select=*', 'POST', payload);
    }

    // Intentar sincronizar ya
    await sync.procesar();
  }

  Future<void> reconciliar(String idLocal, {String? idRemoto}) async {
    await bd.marcarTicketSincronizado(idLocal, idRemoto: idRemoto);
  }

  Future<void> cambiarEstadoRemoto(String id, String nuevo) async {
    // Si quieres soportar offline para cambios de estado, encola aquí un PATCH
    await sb.from('tickets_soporte').update({'estado': nuevo}).eq('id', id);
  }
}
