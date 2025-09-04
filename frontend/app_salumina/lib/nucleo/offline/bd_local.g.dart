// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bd_local.dart';

// ignore_for_file: type=lint
class $TicketsLocalesTable extends TicketsLocales
    with TableInfo<$TicketsLocalesTable, TicketsLocale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TicketsLocalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idLocalMeta =
      const VerificationMeta('idLocal');
  @override
  late final GeneratedColumn<String> idLocal = GeneratedColumn<String>(
      'id_local', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
      'titulo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descripcionMeta =
      const VerificationMeta('descripcion');
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
      'descripcion', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
      'estado', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('abierto'));
  static const VerificationMeta _prioridadMeta =
      const VerificationMeta('prioridad');
  @override
  late final GeneratedColumn<String> prioridad = GeneratedColumn<String>(
      'prioridad', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('media'));
  static const VerificationMeta _empresaIdMeta =
      const VerificationMeta('empresaId');
  @override
  late final GeneratedColumn<String> empresaId = GeneratedColumn<String>(
      'empresa_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoPorMeta =
      const VerificationMeta('creadoPor');
  @override
  late final GeneratedColumn<String> creadoPor = GeneratedColumn<String>(
      'creado_por', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _idRemotoMeta =
      const VerificationMeta('idRemoto');
  @override
  late final GeneratedColumn<String> idRemoto = GeneratedColumn<String>(
      'id_remoto', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sincronizadoMeta =
      const VerificationMeta('sincronizado');
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
      'sincronizado', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("sincronizado" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        idLocal,
        titulo,
        descripcion,
        estado,
        prioridad,
        empresaId,
        creadoPor,
        creadoEn,
        idRemoto,
        sincronizado
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tickets_locales';
  @override
  VerificationContext validateIntegrity(Insertable<TicketsLocale> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_local')) {
      context.handle(_idLocalMeta,
          idLocal.isAcceptableOrUnknown(data['id_local']!, _idLocalMeta));
    } else if (isInserting) {
      context.missing(_idLocalMeta);
    }
    if (data.containsKey('titulo')) {
      context.handle(_tituloMeta,
          titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta));
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
          _descripcionMeta,
          descripcion.isAcceptableOrUnknown(
              data['descripcion']!, _descripcionMeta));
    }
    if (data.containsKey('estado')) {
      context.handle(_estadoMeta,
          estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta));
    }
    if (data.containsKey('prioridad')) {
      context.handle(_prioridadMeta,
          prioridad.isAcceptableOrUnknown(data['prioridad']!, _prioridadMeta));
    }
    if (data.containsKey('empresa_id')) {
      context.handle(_empresaIdMeta,
          empresaId.isAcceptableOrUnknown(data['empresa_id']!, _empresaIdMeta));
    } else if (isInserting) {
      context.missing(_empresaIdMeta);
    }
    if (data.containsKey('creado_por')) {
      context.handle(_creadoPorMeta,
          creadoPor.isAcceptableOrUnknown(data['creado_por']!, _creadoPorMeta));
    } else if (isInserting) {
      context.missing(_creadoPorMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    }
    if (data.containsKey('id_remoto')) {
      context.handle(_idRemotoMeta,
          idRemoto.isAcceptableOrUnknown(data['id_remoto']!, _idRemotoMeta));
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
          _sincronizadoMeta,
          sincronizado.isAcceptableOrUnknown(
              data['sincronizado']!, _sincronizadoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idLocal};
  @override
  TicketsLocale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TicketsLocale(
      idLocal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_local'])!,
      titulo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}titulo'])!,
      descripcion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descripcion']),
      estado: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}estado'])!,
      prioridad: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prioridad'])!,
      empresaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}empresa_id'])!,
      creadoPor: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}creado_por'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}creado_en'])!,
      idRemoto: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_remoto']),
      sincronizado: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sincronizado'])!,
    );
  }

  @override
  $TicketsLocalesTable createAlias(String alias) {
    return $TicketsLocalesTable(attachedDatabase, alias);
  }
}

class TicketsLocale extends DataClass implements Insertable<TicketsLocale> {
  final String idLocal;
  final String titulo;
  final String? descripcion;
  final String estado;
  final String prioridad;
  final String empresaId;
  final String creadoPor;
  final DateTime creadoEn;
  final String? idRemoto;
  final bool sincronizado;
  const TicketsLocale(
      {required this.idLocal,
      required this.titulo,
      this.descripcion,
      required this.estado,
      required this.prioridad,
      required this.empresaId,
      required this.creadoPor,
      required this.creadoEn,
      this.idRemoto,
      required this.sincronizado});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_local'] = Variable<String>(idLocal);
    map['titulo'] = Variable<String>(titulo);
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['estado'] = Variable<String>(estado);
    map['prioridad'] = Variable<String>(prioridad);
    map['empresa_id'] = Variable<String>(empresaId);
    map['creado_por'] = Variable<String>(creadoPor);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    if (!nullToAbsent || idRemoto != null) {
      map['id_remoto'] = Variable<String>(idRemoto);
    }
    map['sincronizado'] = Variable<bool>(sincronizado);
    return map;
  }

  TicketsLocalesCompanion toCompanion(bool nullToAbsent) {
    return TicketsLocalesCompanion(
      idLocal: Value(idLocal),
      titulo: Value(titulo),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      estado: Value(estado),
      prioridad: Value(prioridad),
      empresaId: Value(empresaId),
      creadoPor: Value(creadoPor),
      creadoEn: Value(creadoEn),
      idRemoto: idRemoto == null && nullToAbsent
          ? const Value.absent()
          : Value(idRemoto),
      sincronizado: Value(sincronizado),
    );
  }

  factory TicketsLocale.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TicketsLocale(
      idLocal: serializer.fromJson<String>(json['idLocal']),
      titulo: serializer.fromJson<String>(json['titulo']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      estado: serializer.fromJson<String>(json['estado']),
      prioridad: serializer.fromJson<String>(json['prioridad']),
      empresaId: serializer.fromJson<String>(json['empresaId']),
      creadoPor: serializer.fromJson<String>(json['creadoPor']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      idRemoto: serializer.fromJson<String?>(json['idRemoto']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idLocal': serializer.toJson<String>(idLocal),
      'titulo': serializer.toJson<String>(titulo),
      'descripcion': serializer.toJson<String?>(descripcion),
      'estado': serializer.toJson<String>(estado),
      'prioridad': serializer.toJson<String>(prioridad),
      'empresaId': serializer.toJson<String>(empresaId),
      'creadoPor': serializer.toJson<String>(creadoPor),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'idRemoto': serializer.toJson<String?>(idRemoto),
      'sincronizado': serializer.toJson<bool>(sincronizado),
    };
  }

  TicketsLocale copyWith(
          {String? idLocal,
          String? titulo,
          Value<String?> descripcion = const Value.absent(),
          String? estado,
          String? prioridad,
          String? empresaId,
          String? creadoPor,
          DateTime? creadoEn,
          Value<String?> idRemoto = const Value.absent(),
          bool? sincronizado}) =>
      TicketsLocale(
        idLocal: idLocal ?? this.idLocal,
        titulo: titulo ?? this.titulo,
        descripcion: descripcion.present ? descripcion.value : this.descripcion,
        estado: estado ?? this.estado,
        prioridad: prioridad ?? this.prioridad,
        empresaId: empresaId ?? this.empresaId,
        creadoPor: creadoPor ?? this.creadoPor,
        creadoEn: creadoEn ?? this.creadoEn,
        idRemoto: idRemoto.present ? idRemoto.value : this.idRemoto,
        sincronizado: sincronizado ?? this.sincronizado,
      );
  TicketsLocale copyWithCompanion(TicketsLocalesCompanion data) {
    return TicketsLocale(
      idLocal: data.idLocal.present ? data.idLocal.value : this.idLocal,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      descripcion:
          data.descripcion.present ? data.descripcion.value : this.descripcion,
      estado: data.estado.present ? data.estado.value : this.estado,
      prioridad: data.prioridad.present ? data.prioridad.value : this.prioridad,
      empresaId: data.empresaId.present ? data.empresaId.value : this.empresaId,
      creadoPor: data.creadoPor.present ? data.creadoPor.value : this.creadoPor,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      idRemoto: data.idRemoto.present ? data.idRemoto.value : this.idRemoto,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TicketsLocale(')
          ..write('idLocal: $idLocal, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado, ')
          ..write('prioridad: $prioridad, ')
          ..write('empresaId: $empresaId, ')
          ..write('creadoPor: $creadoPor, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('idRemoto: $idRemoto, ')
          ..write('sincronizado: $sincronizado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(idLocal, titulo, descripcion, estado,
      prioridad, empresaId, creadoPor, creadoEn, idRemoto, sincronizado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TicketsLocale &&
          other.idLocal == this.idLocal &&
          other.titulo == this.titulo &&
          other.descripcion == this.descripcion &&
          other.estado == this.estado &&
          other.prioridad == this.prioridad &&
          other.empresaId == this.empresaId &&
          other.creadoPor == this.creadoPor &&
          other.creadoEn == this.creadoEn &&
          other.idRemoto == this.idRemoto &&
          other.sincronizado == this.sincronizado);
}

class TicketsLocalesCompanion extends UpdateCompanion<TicketsLocale> {
  final Value<String> idLocal;
  final Value<String> titulo;
  final Value<String?> descripcion;
  final Value<String> estado;
  final Value<String> prioridad;
  final Value<String> empresaId;
  final Value<String> creadoPor;
  final Value<DateTime> creadoEn;
  final Value<String?> idRemoto;
  final Value<bool> sincronizado;
  final Value<int> rowid;
  const TicketsLocalesCompanion({
    this.idLocal = const Value.absent(),
    this.titulo = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.prioridad = const Value.absent(),
    this.empresaId = const Value.absent(),
    this.creadoPor = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.idRemoto = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TicketsLocalesCompanion.insert({
    required String idLocal,
    required String titulo,
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.prioridad = const Value.absent(),
    required String empresaId,
    required String creadoPor,
    this.creadoEn = const Value.absent(),
    this.idRemoto = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : idLocal = Value(idLocal),
        titulo = Value(titulo),
        empresaId = Value(empresaId),
        creadoPor = Value(creadoPor);
  static Insertable<TicketsLocale> custom({
    Expression<String>? idLocal,
    Expression<String>? titulo,
    Expression<String>? descripcion,
    Expression<String>? estado,
    Expression<String>? prioridad,
    Expression<String>? empresaId,
    Expression<String>? creadoPor,
    Expression<DateTime>? creadoEn,
    Expression<String>? idRemoto,
    Expression<bool>? sincronizado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idLocal != null) 'id_local': idLocal,
      if (titulo != null) 'titulo': titulo,
      if (descripcion != null) 'descripcion': descripcion,
      if (estado != null) 'estado': estado,
      if (prioridad != null) 'prioridad': prioridad,
      if (empresaId != null) 'empresa_id': empresaId,
      if (creadoPor != null) 'creado_por': creadoPor,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (idRemoto != null) 'id_remoto': idRemoto,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TicketsLocalesCompanion copyWith(
      {Value<String>? idLocal,
      Value<String>? titulo,
      Value<String?>? descripcion,
      Value<String>? estado,
      Value<String>? prioridad,
      Value<String>? empresaId,
      Value<String>? creadoPor,
      Value<DateTime>? creadoEn,
      Value<String?>? idRemoto,
      Value<bool>? sincronizado,
      Value<int>? rowid}) {
    return TicketsLocalesCompanion(
      idLocal: idLocal ?? this.idLocal,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      estado: estado ?? this.estado,
      prioridad: prioridad ?? this.prioridad,
      empresaId: empresaId ?? this.empresaId,
      creadoPor: creadoPor ?? this.creadoPor,
      creadoEn: creadoEn ?? this.creadoEn,
      idRemoto: idRemoto ?? this.idRemoto,
      sincronizado: sincronizado ?? this.sincronizado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idLocal.present) {
      map['id_local'] = Variable<String>(idLocal.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (prioridad.present) {
      map['prioridad'] = Variable<String>(prioridad.value);
    }
    if (empresaId.present) {
      map['empresa_id'] = Variable<String>(empresaId.value);
    }
    if (creadoPor.present) {
      map['creado_por'] = Variable<String>(creadoPor.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (idRemoto.present) {
      map['id_remoto'] = Variable<String>(idRemoto.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TicketsLocalesCompanion(')
          ..write('idLocal: $idLocal, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado, ')
          ..write('prioridad: $prioridad, ')
          ..write('empresaId: $empresaId, ')
          ..write('creadoPor: $creadoPor, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('idRemoto: $idRemoto, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ColaEventosTable extends ColaEventos
    with TableInfo<$ColaEventosTable, ColaEvento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ColaEventosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _destinoMeta =
      const VerificationMeta('destino');
  @override
  late final GeneratedColumn<String> destino = GeneratedColumn<String>(
      'destino', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _metodoMeta = const VerificationMeta('metodo');
  @override
  late final GeneratedColumn<String> metodo = GeneratedColumn<String>(
      'metodo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reintentosMeta =
      const VerificationMeta('reintentos');
  @override
  late final GeneratedColumn<int> reintentos = GeneratedColumn<int>(
      'reintentos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _proximoIntentoMeta =
      const VerificationMeta('proximoIntento');
  @override
  late final GeneratedColumn<DateTime> proximoIntento =
      GeneratedColumn<DateTime>('proximo_intento', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: false,
          defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, destino, metodo, payloadJson, reintentos, proximoIntento];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cola_eventos';
  @override
  VerificationContext validateIntegrity(Insertable<ColaEvento> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('destino')) {
      context.handle(_destinoMeta,
          destino.isAcceptableOrUnknown(data['destino']!, _destinoMeta));
    } else if (isInserting) {
      context.missing(_destinoMeta);
    }
    if (data.containsKey('metodo')) {
      context.handle(_metodoMeta,
          metodo.isAcceptableOrUnknown(data['metodo']!, _metodoMeta));
    } else if (isInserting) {
      context.missing(_metodoMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('reintentos')) {
      context.handle(
          _reintentosMeta,
          reintentos.isAcceptableOrUnknown(
              data['reintentos']!, _reintentosMeta));
    }
    if (data.containsKey('proximo_intento')) {
      context.handle(
          _proximoIntentoMeta,
          proximoIntento.isAcceptableOrUnknown(
              data['proximo_intento']!, _proximoIntentoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ColaEvento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ColaEvento(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      destino: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}destino'])!,
      metodo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metodo'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      reintentos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reintentos'])!,
      proximoIntento: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}proximo_intento'])!,
    );
  }

  @override
  $ColaEventosTable createAlias(String alias) {
    return $ColaEventosTable(attachedDatabase, alias);
  }
}

class ColaEvento extends DataClass implements Insertable<ColaEvento> {
  final int id;
  final String destino;
  final String metodo;
  final String payloadJson;
  final int reintentos;
  final DateTime proximoIntento;
  const ColaEvento(
      {required this.id,
      required this.destino,
      required this.metodo,
      required this.payloadJson,
      required this.reintentos,
      required this.proximoIntento});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['destino'] = Variable<String>(destino);
    map['metodo'] = Variable<String>(metodo);
    map['payload_json'] = Variable<String>(payloadJson);
    map['reintentos'] = Variable<int>(reintentos);
    map['proximo_intento'] = Variable<DateTime>(proximoIntento);
    return map;
  }

  ColaEventosCompanion toCompanion(bool nullToAbsent) {
    return ColaEventosCompanion(
      id: Value(id),
      destino: Value(destino),
      metodo: Value(metodo),
      payloadJson: Value(payloadJson),
      reintentos: Value(reintentos),
      proximoIntento: Value(proximoIntento),
    );
  }

  factory ColaEvento.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ColaEvento(
      id: serializer.fromJson<int>(json['id']),
      destino: serializer.fromJson<String>(json['destino']),
      metodo: serializer.fromJson<String>(json['metodo']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      reintentos: serializer.fromJson<int>(json['reintentos']),
      proximoIntento: serializer.fromJson<DateTime>(json['proximoIntento']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'destino': serializer.toJson<String>(destino),
      'metodo': serializer.toJson<String>(metodo),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'reintentos': serializer.toJson<int>(reintentos),
      'proximoIntento': serializer.toJson<DateTime>(proximoIntento),
    };
  }

  ColaEvento copyWith(
          {int? id,
          String? destino,
          String? metodo,
          String? payloadJson,
          int? reintentos,
          DateTime? proximoIntento}) =>
      ColaEvento(
        id: id ?? this.id,
        destino: destino ?? this.destino,
        metodo: metodo ?? this.metodo,
        payloadJson: payloadJson ?? this.payloadJson,
        reintentos: reintentos ?? this.reintentos,
        proximoIntento: proximoIntento ?? this.proximoIntento,
      );
  ColaEvento copyWithCompanion(ColaEventosCompanion data) {
    return ColaEvento(
      id: data.id.present ? data.id.value : this.id,
      destino: data.destino.present ? data.destino.value : this.destino,
      metodo: data.metodo.present ? data.metodo.value : this.metodo,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      reintentos:
          data.reintentos.present ? data.reintentos.value : this.reintentos,
      proximoIntento: data.proximoIntento.present
          ? data.proximoIntento.value
          : this.proximoIntento,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ColaEvento(')
          ..write('id: $id, ')
          ..write('destino: $destino, ')
          ..write('metodo: $metodo, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('reintentos: $reintentos, ')
          ..write('proximoIntento: $proximoIntento')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, destino, metodo, payloadJson, reintentos, proximoIntento);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ColaEvento &&
          other.id == this.id &&
          other.destino == this.destino &&
          other.metodo == this.metodo &&
          other.payloadJson == this.payloadJson &&
          other.reintentos == this.reintentos &&
          other.proximoIntento == this.proximoIntento);
}

class ColaEventosCompanion extends UpdateCompanion<ColaEvento> {
  final Value<int> id;
  final Value<String> destino;
  final Value<String> metodo;
  final Value<String> payloadJson;
  final Value<int> reintentos;
  final Value<DateTime> proximoIntento;
  const ColaEventosCompanion({
    this.id = const Value.absent(),
    this.destino = const Value.absent(),
    this.metodo = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.reintentos = const Value.absent(),
    this.proximoIntento = const Value.absent(),
  });
  ColaEventosCompanion.insert({
    this.id = const Value.absent(),
    required String destino,
    required String metodo,
    required String payloadJson,
    this.reintentos = const Value.absent(),
    this.proximoIntento = const Value.absent(),
  })  : destino = Value(destino),
        metodo = Value(metodo),
        payloadJson = Value(payloadJson);
  static Insertable<ColaEvento> custom({
    Expression<int>? id,
    Expression<String>? destino,
    Expression<String>? metodo,
    Expression<String>? payloadJson,
    Expression<int>? reintentos,
    Expression<DateTime>? proximoIntento,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (destino != null) 'destino': destino,
      if (metodo != null) 'metodo': metodo,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (reintentos != null) 'reintentos': reintentos,
      if (proximoIntento != null) 'proximo_intento': proximoIntento,
    });
  }

  ColaEventosCompanion copyWith(
      {Value<int>? id,
      Value<String>? destino,
      Value<String>? metodo,
      Value<String>? payloadJson,
      Value<int>? reintentos,
      Value<DateTime>? proximoIntento}) {
    return ColaEventosCompanion(
      id: id ?? this.id,
      destino: destino ?? this.destino,
      metodo: metodo ?? this.metodo,
      payloadJson: payloadJson ?? this.payloadJson,
      reintentos: reintentos ?? this.reintentos,
      proximoIntento: proximoIntento ?? this.proximoIntento,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (destino.present) {
      map['destino'] = Variable<String>(destino.value);
    }
    if (metodo.present) {
      map['metodo'] = Variable<String>(metodo.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (reintentos.present) {
      map['reintentos'] = Variable<int>(reintentos.value);
    }
    if (proximoIntento.present) {
      map['proximo_intento'] = Variable<DateTime>(proximoIntento.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ColaEventosCompanion(')
          ..write('id: $id, ')
          ..write('destino: $destino, ')
          ..write('metodo: $metodo, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('reintentos: $reintentos, ')
          ..write('proximoIntento: $proximoIntento')
          ..write(')'))
        .toString();
  }
}

abstract class _$BDLocal extends GeneratedDatabase {
  _$BDLocal(QueryExecutor e) : super(e);
  $BDLocalManager get managers => $BDLocalManager(this);
  late final $TicketsLocalesTable ticketsLocales = $TicketsLocalesTable(this);
  late final $ColaEventosTable colaEventos = $ColaEventosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [ticketsLocales, colaEventos];
}

typedef $$TicketsLocalesTableCreateCompanionBuilder = TicketsLocalesCompanion
    Function({
  required String idLocal,
  required String titulo,
  Value<String?> descripcion,
  Value<String> estado,
  Value<String> prioridad,
  required String empresaId,
  required String creadoPor,
  Value<DateTime> creadoEn,
  Value<String?> idRemoto,
  Value<bool> sincronizado,
  Value<int> rowid,
});
typedef $$TicketsLocalesTableUpdateCompanionBuilder = TicketsLocalesCompanion
    Function({
  Value<String> idLocal,
  Value<String> titulo,
  Value<String?> descripcion,
  Value<String> estado,
  Value<String> prioridad,
  Value<String> empresaId,
  Value<String> creadoPor,
  Value<DateTime> creadoEn,
  Value<String?> idRemoto,
  Value<bool> sincronizado,
  Value<int> rowid,
});

class $$TicketsLocalesTableFilterComposer
    extends Composer<_$BDLocal, $TicketsLocalesTable> {
  $$TicketsLocalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idLocal => $composableBuilder(
      column: $table.idLocal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titulo => $composableBuilder(
      column: $table.titulo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prioridad => $composableBuilder(
      column: $table.prioridad, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get empresaId => $composableBuilder(
      column: $table.empresaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get creadoPor => $composableBuilder(
      column: $table.creadoPor, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idRemoto => $composableBuilder(
      column: $table.idRemoto, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => ColumnFilters(column));
}

class $$TicketsLocalesTableOrderingComposer
    extends Composer<_$BDLocal, $TicketsLocalesTable> {
  $$TicketsLocalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idLocal => $composableBuilder(
      column: $table.idLocal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titulo => $composableBuilder(
      column: $table.titulo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prioridad => $composableBuilder(
      column: $table.prioridad, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get empresaId => $composableBuilder(
      column: $table.empresaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get creadoPor => $composableBuilder(
      column: $table.creadoPor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idRemoto => $composableBuilder(
      column: $table.idRemoto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado,
      builder: (column) => ColumnOrderings(column));
}

class $$TicketsLocalesTableAnnotationComposer
    extends Composer<_$BDLocal, $TicketsLocalesTable> {
  $$TicketsLocalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idLocal =>
      $composableBuilder(column: $table.idLocal, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get prioridad =>
      $composableBuilder(column: $table.prioridad, builder: (column) => column);

  GeneratedColumn<String> get empresaId =>
      $composableBuilder(column: $table.empresaId, builder: (column) => column);

  GeneratedColumn<String> get creadoPor =>
      $composableBuilder(column: $table.creadoPor, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get idRemoto =>
      $composableBuilder(column: $table.idRemoto, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => column);
}

class $$TicketsLocalesTableTableManager extends RootTableManager<
    _$BDLocal,
    $TicketsLocalesTable,
    TicketsLocale,
    $$TicketsLocalesTableFilterComposer,
    $$TicketsLocalesTableOrderingComposer,
    $$TicketsLocalesTableAnnotationComposer,
    $$TicketsLocalesTableCreateCompanionBuilder,
    $$TicketsLocalesTableUpdateCompanionBuilder,
    (
      TicketsLocale,
      BaseReferences<_$BDLocal, $TicketsLocalesTable, TicketsLocale>
    ),
    TicketsLocale,
    PrefetchHooks Function()> {
  $$TicketsLocalesTableTableManager(_$BDLocal db, $TicketsLocalesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TicketsLocalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TicketsLocalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TicketsLocalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> idLocal = const Value.absent(),
            Value<String> titulo = const Value.absent(),
            Value<String?> descripcion = const Value.absent(),
            Value<String> estado = const Value.absent(),
            Value<String> prioridad = const Value.absent(),
            Value<String> empresaId = const Value.absent(),
            Value<String> creadoPor = const Value.absent(),
            Value<DateTime> creadoEn = const Value.absent(),
            Value<String?> idRemoto = const Value.absent(),
            Value<bool> sincronizado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TicketsLocalesCompanion(
            idLocal: idLocal,
            titulo: titulo,
            descripcion: descripcion,
            estado: estado,
            prioridad: prioridad,
            empresaId: empresaId,
            creadoPor: creadoPor,
            creadoEn: creadoEn,
            idRemoto: idRemoto,
            sincronizado: sincronizado,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String idLocal,
            required String titulo,
            Value<String?> descripcion = const Value.absent(),
            Value<String> estado = const Value.absent(),
            Value<String> prioridad = const Value.absent(),
            required String empresaId,
            required String creadoPor,
            Value<DateTime> creadoEn = const Value.absent(),
            Value<String?> idRemoto = const Value.absent(),
            Value<bool> sincronizado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TicketsLocalesCompanion.insert(
            idLocal: idLocal,
            titulo: titulo,
            descripcion: descripcion,
            estado: estado,
            prioridad: prioridad,
            empresaId: empresaId,
            creadoPor: creadoPor,
            creadoEn: creadoEn,
            idRemoto: idRemoto,
            sincronizado: sincronizado,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TicketsLocalesTableProcessedTableManager = ProcessedTableManager<
    _$BDLocal,
    $TicketsLocalesTable,
    TicketsLocale,
    $$TicketsLocalesTableFilterComposer,
    $$TicketsLocalesTableOrderingComposer,
    $$TicketsLocalesTableAnnotationComposer,
    $$TicketsLocalesTableCreateCompanionBuilder,
    $$TicketsLocalesTableUpdateCompanionBuilder,
    (
      TicketsLocale,
      BaseReferences<_$BDLocal, $TicketsLocalesTable, TicketsLocale>
    ),
    TicketsLocale,
    PrefetchHooks Function()>;
typedef $$ColaEventosTableCreateCompanionBuilder = ColaEventosCompanion
    Function({
  Value<int> id,
  required String destino,
  required String metodo,
  required String payloadJson,
  Value<int> reintentos,
  Value<DateTime> proximoIntento,
});
typedef $$ColaEventosTableUpdateCompanionBuilder = ColaEventosCompanion
    Function({
  Value<int> id,
  Value<String> destino,
  Value<String> metodo,
  Value<String> payloadJson,
  Value<int> reintentos,
  Value<DateTime> proximoIntento,
});

class $$ColaEventosTableFilterComposer
    extends Composer<_$BDLocal, $ColaEventosTable> {
  $$ColaEventosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get destino => $composableBuilder(
      column: $table.destino, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metodo => $composableBuilder(
      column: $table.metodo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reintentos => $composableBuilder(
      column: $table.reintentos, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get proximoIntento => $composableBuilder(
      column: $table.proximoIntento,
      builder: (column) => ColumnFilters(column));
}

class $$ColaEventosTableOrderingComposer
    extends Composer<_$BDLocal, $ColaEventosTable> {
  $$ColaEventosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get destino => $composableBuilder(
      column: $table.destino, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metodo => $composableBuilder(
      column: $table.metodo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reintentos => $composableBuilder(
      column: $table.reintentos, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get proximoIntento => $composableBuilder(
      column: $table.proximoIntento,
      builder: (column) => ColumnOrderings(column));
}

class $$ColaEventosTableAnnotationComposer
    extends Composer<_$BDLocal, $ColaEventosTable> {
  $$ColaEventosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get destino =>
      $composableBuilder(column: $table.destino, builder: (column) => column);

  GeneratedColumn<String> get metodo =>
      $composableBuilder(column: $table.metodo, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get reintentos => $composableBuilder(
      column: $table.reintentos, builder: (column) => column);

  GeneratedColumn<DateTime> get proximoIntento => $composableBuilder(
      column: $table.proximoIntento, builder: (column) => column);
}

class $$ColaEventosTableTableManager extends RootTableManager<
    _$BDLocal,
    $ColaEventosTable,
    ColaEvento,
    $$ColaEventosTableFilterComposer,
    $$ColaEventosTableOrderingComposer,
    $$ColaEventosTableAnnotationComposer,
    $$ColaEventosTableCreateCompanionBuilder,
    $$ColaEventosTableUpdateCompanionBuilder,
    (ColaEvento, BaseReferences<_$BDLocal, $ColaEventosTable, ColaEvento>),
    ColaEvento,
    PrefetchHooks Function()> {
  $$ColaEventosTableTableManager(_$BDLocal db, $ColaEventosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ColaEventosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ColaEventosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ColaEventosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> destino = const Value.absent(),
            Value<String> metodo = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> reintentos = const Value.absent(),
            Value<DateTime> proximoIntento = const Value.absent(),
          }) =>
              ColaEventosCompanion(
            id: id,
            destino: destino,
            metodo: metodo,
            payloadJson: payloadJson,
            reintentos: reintentos,
            proximoIntento: proximoIntento,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String destino,
            required String metodo,
            required String payloadJson,
            Value<int> reintentos = const Value.absent(),
            Value<DateTime> proximoIntento = const Value.absent(),
          }) =>
              ColaEventosCompanion.insert(
            id: id,
            destino: destino,
            metodo: metodo,
            payloadJson: payloadJson,
            reintentos: reintentos,
            proximoIntento: proximoIntento,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ColaEventosTableProcessedTableManager = ProcessedTableManager<
    _$BDLocal,
    $ColaEventosTable,
    ColaEvento,
    $$ColaEventosTableFilterComposer,
    $$ColaEventosTableOrderingComposer,
    $$ColaEventosTableAnnotationComposer,
    $$ColaEventosTableCreateCompanionBuilder,
    $$ColaEventosTableUpdateCompanionBuilder,
    (ColaEvento, BaseReferences<_$BDLocal, $ColaEventosTable, ColaEvento>),
    ColaEvento,
    PrefetchHooks Function()>;

class $BDLocalManager {
  final _$BDLocal _db;
  $BDLocalManager(this._db);
  $$TicketsLocalesTableTableManager get ticketsLocales =>
      $$TicketsLocalesTableTableManager(_db, _db.ticketsLocales);
  $$ColaEventosTableTableManager get colaEventos =>
      $$ColaEventosTableTableManager(_db, _db.colaEventos);
}
