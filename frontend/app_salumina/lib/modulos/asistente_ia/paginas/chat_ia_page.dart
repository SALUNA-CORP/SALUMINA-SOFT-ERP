import 'package:flutter/material.dart';
import '../../../nucleo/ui/layout_futurista.dart';
import '../servicios/cliente_ia.dart';

class ChatIAPage extends StatefulWidget {
  const ChatIAPage({super.key});
  @override
  State<ChatIAPage> createState() => _ChatIAPageState();
}

class _ChatIAPageState extends State<ChatIAPage> {
  final TextEditingController _ctrl = TextEditingController();
  final List<_Msg> _historial = [];
  late final ClienteIA _ia;

  @override
  void initState() {
    super.initState();
    final base = const String.fromEnvironment('GATEWAY_BASE', defaultValue: 'http://localhost:8080/api');
    _ia = ClienteIA(base);
  }

  Future<void> _enviar() async {
    final texto = _ctrl.text.trim();
    if (texto.isEmpty) return;
    setState(() {
      _historial.add(_Msg(rol: 'usuario', texto: texto));
      _ctrl.clear();
    });
    try {
      final resp = await _ia.chat(texto);
      setState(() => _historial.add(_Msg(rol: 'ia', texto: resp)));
    } catch (e) {
      setState(() => _historial.add(_Msg(rol: 'ia', texto: 'Lo siento, ocurrió un error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MarcoConSidebar(
      titulo: 'Asistente IA — Chat',
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _historial.length,
              itemBuilder: (_, i) {
                final m = _historial[i];
                final alineacion = m.rol == 'usuario' ? Alignment.centerRight : Alignment.centerLeft;
                final color = m.rol == 'usuario'
                    ? Colors.blueAccent.withOpacity(0.2)
                    : Colors.greenAccent.withOpacity(0.2);
                return Align(
                  alignment: alineacion,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
                    child: Text(m.texto),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: 'Escribe tu mensaje...'), onSubmitted: (_) => _enviar())),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _enviar, child: const Text('Enviar')),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Msg {
  final String rol;
  final String texto;
  _Msg({required this.rol, required this.texto});
}
