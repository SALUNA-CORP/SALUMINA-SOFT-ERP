import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../nucleo/plugins/registro_plugins.dart';

class GestorPluginsPage extends StatelessWidget {
  const GestorPluginsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final registro = context.watch<RegistroPlugins>();
    return Scaffold(
      appBar: AppBar(title: const Text('Gestor de Plugins')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: registro.plugins.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final p = registro.plugins[i];
          return SwitchListTile(
            title: Text('${p.nombre} (${p.version})'),
            subtitle: Text(p.id),
            value: p.activado.value,
            onChanged: (v) => registro.setActivado(p.id, v),
          );
        },
      ),
    );
  }
}
