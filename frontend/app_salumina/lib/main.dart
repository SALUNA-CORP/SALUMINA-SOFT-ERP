// main.dart — SALUMINA ERP (offline-first)
// - Inicializa Firebase (FlutterFire) con login anónimo (DEV)
// - Inicializa Supabase (anon) para lecturas/updates (según políticas)
// - Inicializa base local (Drift) + sincronizador de cola (HTTP → Gateway)
// - Registra plugins y estado global (incluye Soporte Offline)
// - Usa tema futurista y GoRouter (debes tener tu función construirRouter o rutas configuradas)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Firebase
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart'; // Generado por `flutterfire configure`

// Supabase
import 'package:supabase_flutter/supabase_flutter.dart';

// Router (usa go_router en tu proyecto)
import 'nucleo/navegacion/rutas.dart';

// Tema futurista (tu implementación)
import 'nucleo/tema/tema_futurista.dart';

// Registro de plugins (tu implementación)
import 'nucleo/plugins/registro_plugins.dart';

// Sidebar y contadores para UI
import 'nucleo/ui/sidebar_controller.dart';

// OFFLINE: Drift + Sincronizador
import 'nucleo/offline/bd_local.dart';
import 'nucleo/offline/sincronizador.dart';

// Soporte Offline (estado + repo)
import 'modulos/soporte/estado/estado_soporte.dart';
import 'modulos/soporte/datos/repositorio_soporte_offline.dart';

// Plugins que quieras cargar de inicio
import 'modulos/core/core_plugin.dart';
import 'modulos/inventario/inventario_plugin.dart';
import 'modulos/facturacion/facturacion_plugin.dart';
import 'modulos/asistente_ia/asistente_ia_plugin.dart';
import 'modulos/soporte/soporte_plugin.dart';

Future<void> _inicializarFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Login anónimo para DEV (así obtienes un ID Token que el Gateway puede validar si lo activas)
  try {
    final auth = FirebaseAuth.instance;
    if (auth.currentUser == null) {
      await auth.signInAnonymously();
    }
  } catch (e) {
    // En producción, maneja errores de autenticación según tu UX
    // ignore: avoid_print
    print('Advertencia: login anónimo no disponible: $e');
  }
}

Future<void> _inicializarSupabase() async {
  const supabaseUrl = String.fromEnvironment('SUPABASE_URL', defaultValue: 'https://TU_URL.supabase.co');
  const supabaseAnon = String.fromEnvironment('SUPABASE_ANON', defaultValue: 'TU_ANON_KEY');

  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnon);
}

Future<(BDLocal, SincronizadorCola)> _inicializarOffline() async {
  // Sincronizador hacia el Gateway (por defecto http://localhost:8080)
  const gatewayBase = String.fromEnvironment('GATEWAY_BASE', defaultValue: 'http://localhost:8080');

  final bd = BDLocal();
  final sync = SincronizadorCola(bd: bd, baseUrl: gatewayBase);
  await sync.iniciar();
  return (bd, sync);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _inicializarFirebase();
  await _inicializarSupabase();
  final (bdLocal, sincronizador) = await _inicializarOffline();

  runApp(AppSalumina(bd: bdLocal, sync: sincronizador));
}

class AppSalumina extends StatefulWidget {
  final BDLocal bd;
  final SincronizadorCola sync;
  const AppSalumina({super.key, required this.bd, required this.sync});

  @override
  State<AppSalumina> createState() => _AppSaluminaState();
}

class _AppSaluminaState extends State<AppSalumina> {
  final registro = RegistroPlugins();

  @override
  void initState() {
    super.initState();
    // Registrar plugins base
    registro.registrar(CorePlugin());
    registro.registrar(InventarioPlugin());
    registro.registrar(FacturacionPlugin());
    registro.registrar(AsistenteIAPlugin());
    registro.registrar(SoportePlugin());

    // En producción, podrías leer desde Supabase qué plugins están activados por tenant
    // y aplicar: registro.setActivado('plugin_id', true/false)
  }

  @override
  Widget build(BuildContext context) {
    // Repositorio Offline para Soporte
    final repoSoporteOffline = RepositorioSoporteOffline(
      Supabase.instance.client,
      widget.bd,
      widget.sync,
    );

    // Tu router (asegúrate de que conozca rutas: '/', '/ia/chat', '/soporte', '/soporte/nuevo', etc.)
    final router = construirRouter(registro);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => registro),
        ChangeNotifierProvider(create: (_) => SidebarController()),
        ChangeNotifierProvider(create: (_) => ContadoresSidebar()),
        ChangeNotifierProvider(create: (_) => EstadoSoporte(repoSoporteOffline)),
      ],
      child: MaterialApp.router(
        title: 'SALUMINA ERP',
        theme: temaFuturistaClaro,
        darkTheme: temaFuturistaOscuro,
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
