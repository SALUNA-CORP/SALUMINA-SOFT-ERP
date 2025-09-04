import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift/web.dart';

part 'bd_local.g.dart';

class TicketsLocales extends Table {
  TextColumn get idLocal => text()();              // uuid local (cliente)
  TextColumn get titulo => text()();
  TextColumn get descripcion => text().nullable()();
  TextColumn get estado => text().withDefault(const Constant('abierto'))();
  TextColumn get prioridad => text().withDefault(const Constant('media'))();
  TextColumn get empresaId => text()();
  TextColumn get creadoPor => text()();
  DateTimeColumn get creadoEn => dateTime().withDefault(currentDateAndTime)();
  TextColumn get idRemoto => text().nullable()();
  BoolColumn get sincronizado => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>>? get primaryKey => {idLocal};
}

class ColaEventos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get destino => text()();                 // ej: "/api/soporte/tickets"
  TextColumn get metodo => text()();                  // "POST", "PATCH", etc.
  TextColumn get payloadJson => text()();
  IntColumn get reintentos => integer().withDefault(const Constant(0))();
  DateTimeColumn get proximoIntento => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [TicketsLocales, ColaEventos])
class BDLocal extends _$BDLocal {
  BDLocal() : super(_abrir());

  @override
  int get schemaVersion => 1;

  // ---------------- Tickets locales ----------------
  Future<void> insertarTicketLocal(Insertable<TicketsLocale> t) =>
      into(ticketsLocales).insert(t);

  Future<List<TicketsLocale>> listarTicketsLocales() =>
      select(ticketsLocales).get();

  Future<void> marcarTicketSincronizado(String idLocal, {String? idRemoto}) async {
    await (update(ticketsLocales)..where((tbl) => tbl.idLocal.equals(idLocal)))
        .write(TicketsLocalesCompanion(
          sincronizado: const Value(true),
          idRemoto: Value(idRemoto),
        ));
  }

  // ---------------- Cola de eventos ----------------
  Future<int> encolar(String destino, String metodo, Map<String, dynamic> payload, {DateTime? cuando}) {
    return into(colaEventos).insert(
      ColaEventosCompanion.insert(
        destino: destino,
        metodo: metodo,
        payloadJson: jsonEncode(payload),
        proximoIntento: Value(cuando ?? DateTime.now()),
      ),
    );
  }

  /// Devuelve eventos cuyo `proximoIntento` ya venció (listo para reintentar)
  Future<List<ColaEvento>> pendientes({int limite = 20}) {
    final ahora = DateTime.now();
    return (select(colaEventos)
          ..where((c) => c.proximoIntento.isSmallerOrEqualValue(ahora))
          ..orderBy([(c) => OrderingTerm.asc(c.proximoIntento)])
          ..limit(limite))
        .get();
  }

  Future<void> reprogramar(ColaEvento ev, Duration backoff) async {
    await (update(colaEventos)..where((c) => c.id.equals(ev.id)))
        .write(ColaEventosCompanion(
          reintentos: Value(ev.reintentos + 1),
          proximoIntento: Value(DateTime.now().add(backoff)),
        ));
  }

  Future<void> borrarEvento(int id) =>
      (delete(colaEventos)..where((c) => c.id.equals(id))).go();
}

// En Web usa IndexedDB por debajo; en desktop/móvil será SQLite.
QueryExecutor _abrir() => WebDatabase('salumina_local_db');
