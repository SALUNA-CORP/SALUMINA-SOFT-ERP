import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import '../../../nucleo/ui/sidebar_controller.dart';
import '../datos/modelo_ticket.dart';
import '../datos/repositorio_soporte_offline.dart';

class EstadoSoporte extends ChangeNotifier {
  final RepositorioSoporteOffline repo;
  EstadoSoporte(this.repo);

  List<Ticket> _tickets = [];
  bool cargando = false;
  String? error;
  String filtro = 'abierto';

  List<Ticket> get tickets => _tickets;

  Future<void> cargar(context) async {
    try {
      cargando = true; error = null; notifyListeners();
      _tickets = await repo.listar(filtroEstado: filtro);

      // actualizar badge
      final cont = Provider.of<ContadoresSidebar>(context, listen: false);
      final abiertos = _tickets.where((t) => t.estado == 'abierto').length;
      cont.setContador('/soporte', abiertos);
    } catch (e) {
      error = 'Error cargando tickets: $e';
    } finally {
      cargando = false; notifyListeners();
    }
  }

  Future<void> crear(
    context, {
    required String empresaId,
    required String uid,
    required String titulo,
    required String descripcion,
    String prioridad = 'media',
  }) async {
    await repo.crearOffline(
      empresaId: empresaId, uid: uid, titulo: titulo, descripcion: descripcion, prioridad: prioridad,
    );
    await cargar(context); // refresca lista (incluirá el local)
  }

  Future<void> cambiarEstado(context, String id, String estado) async {
    try {
      await repo.cambiarEstadoRemoto(id, estado);
      final idx = _tickets.indexWhere((t) => t.id == id);
      if (idx >= 0) {
        final t = _tickets[idx];
        _tickets[idx] = Ticket(
          id: t.id, titulo: t.titulo, descripcion: t.descripcion, estado: estado,
          prioridad: t.prioridad, creadoPor: t.creadoPor, creadoEn: t.creadoEn,
        );
        // badge
        final cont = Provider.of<ContadoresSidebar>(context, listen: false);
        final abiertos = _tickets.where((e) => e.estado == 'abierto').length;
        cont.setContador('/soporte', abiertos);
        notifyListeners();
      }
    } catch (e) {
      error = 'No se pudo cambiar el estado: $e';
      notifyListeners();
    }
  }
}
