import 'dart:convert';
import 'dart:math';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'bd_local.dart';

class SincronizadorCola {
  final BDLocal bd;
  final Uri base; // ej: http://localhost:8080
  bool _corriendo = false;

  SincronizadorCola({required this.bd, required String baseUrl})
      : base = Uri.parse(baseUrl);

  Future<void> iniciar() async {
    if (_corriendo) return;
    _corriendo = true;

    // Listener de conectividad
    Connectivity().onConnectivityChanged.listen((_) => procesar());

    // Timer simple: reintento cada 30s
    _tick();
  }

  void _tick() async {
    while (_corriendo) {
      await Future.delayed(const Duration(seconds: 30));
      await procesar();
    }
  }

  Future<void> procesar() async {
    final lotes = await bd.pendientes(limite: 25);
    for (final ev in lotes) {
      try {
        final cuerpo = jsonDecode(ev.payloadJson) as Map<String, dynamic>;
        final uri = base.replace(path: ev.destino);
        late http.Response r;

        switch (ev.metodo) {
          case 'POST':
            r = await http.post(uri, headers: {'Content-Type': 'application/json'}, body: jsonEncode(cuerpo));
            break;
          default:
            throw Exception('Método no soportado: ${ev.metodo}');
        }

        if (r.statusCode >= 200 && r.statusCode < 300) {
          // éxito → borrar de la cola
          await bd.borrarEvento(ev.id);
          // si vino idRemoto para ticket, el caso se gestiona desde el repositorio
        } else {
          // backoff exponencial con jitter
          final n = ev.reintentos + 1;
          final baseMs = 500 * pow(2, n).toInt(); // 1s, 2s, 4s, 8s...
          final jitter = Random().nextInt(400);
          await bd.reprogramar(ev, Duration(milliseconds: baseMs + jitter));
        }
      } catch (_) {
        // fallo de red/parse → reintenta
        final n = ev.reintentos + 1;
        final baseMs = 500 * pow(2, n).toInt();
        final jitter = Random().nextInt(400);
        await bd.reprogramar(ev, Duration(milliseconds: baseMs + jitter));
      }
    }
  }
}
