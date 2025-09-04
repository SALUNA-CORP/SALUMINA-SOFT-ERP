import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../plugins/registro_plugins.dart';

GoRouter construirRouter(RegistroPlugins registro) {
  final Map<String, WidgetBuilder> rutas = {};
  for (final p in registro.plugins) {
    rutas.addAll(p.registrarRutas());
  }
  return GoRouter(
    routes: rutas.entries.map((e) => GoRoute(
      path: e.key,
      builder: (context, state) => e.value(context),
    )).toList(),
    initialLocation: '/',
  );
}
