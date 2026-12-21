// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientesTable extends Clientes with TableInfo<$ClientesTable, Cliente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _direccionMeta = const VerificationMeta(
    'direccion',
  );
  @override
  late final GeneratedColumn<String> direccion = GeneratedColumn<String>(
    'direccion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudMeta = const VerificationMeta(
    'latitud',
  );
  @override
  late final GeneratedColumn<double> latitud = GeneratedColumn<double>(
    'latitud',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudMeta = const VerificationMeta(
    'longitud',
  );
  @override
  late final GeneratedColumn<double> longitud = GeneratedColumn<double>(
    'longitud',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoCasaPathMeta = const VerificationMeta(
    'fotoCasaPath',
  );
  @override
  late final GeneratedColumn<String> fotoCasaPath = GeneratedColumn<String>(
    'foto_casa_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    telefono,
    direccion,
    latitud,
    longitud,
    fotoCasaPath,
    notas,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cliente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('direccion')) {
      context.handle(
        _direccionMeta,
        direccion.isAcceptableOrUnknown(data['direccion']!, _direccionMeta),
      );
    }
    if (data.containsKey('latitud')) {
      context.handle(
        _latitudMeta,
        latitud.isAcceptableOrUnknown(data['latitud']!, _latitudMeta),
      );
    }
    if (data.containsKey('longitud')) {
      context.handle(
        _longitudMeta,
        longitud.isAcceptableOrUnknown(data['longitud']!, _longitudMeta),
      );
    }
    if (data.containsKey('foto_casa_path')) {
      context.handle(
        _fotoCasaPathMeta,
        fotoCasaPath.isAcceptableOrUnknown(
          data['foto_casa_path']!,
          _fotoCasaPathMeta,
        ),
      );
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cliente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cliente(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      direccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion'],
      ),
      latitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitud'],
      ),
      longitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitud'],
      ),
      fotoCasaPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_casa_path'],
      ),
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $ClientesTable createAlias(String alias) {
    return $ClientesTable(attachedDatabase, alias);
  }
}

class Cliente extends DataClass implements Insertable<Cliente> {
  final int id;
  final String nombre;
  final String? telefono;
  final String? direccion;
  final double? latitud;
  final double? longitud;
  final String? fotoCasaPath;
  final String? notas;
  final bool activo;
  const Cliente({
    required this.id,
    required this.nombre,
    this.telefono,
    this.direccion,
    this.latitud,
    this.longitud,
    this.fotoCasaPath,
    this.notas,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    if (!nullToAbsent || direccion != null) {
      map['direccion'] = Variable<String>(direccion);
    }
    if (!nullToAbsent || latitud != null) {
      map['latitud'] = Variable<double>(latitud);
    }
    if (!nullToAbsent || longitud != null) {
      map['longitud'] = Variable<double>(longitud);
    }
    if (!nullToAbsent || fotoCasaPath != null) {
      map['foto_casa_path'] = Variable<String>(fotoCasaPath);
    }
    if (!nullToAbsent || notas != null) {
      map['notas'] = Variable<String>(notas);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  ClientesCompanion toCompanion(bool nullToAbsent) {
    return ClientesCompanion(
      id: Value(id),
      nombre: Value(nombre),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      direccion: direccion == null && nullToAbsent
          ? const Value.absent()
          : Value(direccion),
      latitud: latitud == null && nullToAbsent
          ? const Value.absent()
          : Value(latitud),
      longitud: longitud == null && nullToAbsent
          ? const Value.absent()
          : Value(longitud),
      fotoCasaPath: fotoCasaPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoCasaPath),
      notas: notas == null && nullToAbsent
          ? const Value.absent()
          : Value(notas),
      activo: Value(activo),
    );
  }

  factory Cliente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cliente(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      direccion: serializer.fromJson<String?>(json['direccion']),
      latitud: serializer.fromJson<double?>(json['latitud']),
      longitud: serializer.fromJson<double?>(json['longitud']),
      fotoCasaPath: serializer.fromJson<String?>(json['fotoCasaPath']),
      notas: serializer.fromJson<String?>(json['notas']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'telefono': serializer.toJson<String?>(telefono),
      'direccion': serializer.toJson<String?>(direccion),
      'latitud': serializer.toJson<double?>(latitud),
      'longitud': serializer.toJson<double?>(longitud),
      'fotoCasaPath': serializer.toJson<String?>(fotoCasaPath),
      'notas': serializer.toJson<String?>(notas),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  Cliente copyWith({
    int? id,
    String? nombre,
    Value<String?> telefono = const Value.absent(),
    Value<String?> direccion = const Value.absent(),
    Value<double?> latitud = const Value.absent(),
    Value<double?> longitud = const Value.absent(),
    Value<String?> fotoCasaPath = const Value.absent(),
    Value<String?> notas = const Value.absent(),
    bool? activo,
  }) => Cliente(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    telefono: telefono.present ? telefono.value : this.telefono,
    direccion: direccion.present ? direccion.value : this.direccion,
    latitud: latitud.present ? latitud.value : this.latitud,
    longitud: longitud.present ? longitud.value : this.longitud,
    fotoCasaPath: fotoCasaPath.present ? fotoCasaPath.value : this.fotoCasaPath,
    notas: notas.present ? notas.value : this.notas,
    activo: activo ?? this.activo,
  );
  Cliente copyWithCompanion(ClientesCompanion data) {
    return Cliente(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      direccion: data.direccion.present ? data.direccion.value : this.direccion,
      latitud: data.latitud.present ? data.latitud.value : this.latitud,
      longitud: data.longitud.present ? data.longitud.value : this.longitud,
      fotoCasaPath: data.fotoCasaPath.present
          ? data.fotoCasaPath.value
          : this.fotoCasaPath,
      notas: data.notas.present ? data.notas.value : this.notas,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cliente(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('direccion: $direccion, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('fotoCasaPath: $fotoCasaPath, ')
          ..write('notas: $notas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    telefono,
    direccion,
    latitud,
    longitud,
    fotoCasaPath,
    notas,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cliente &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.telefono == this.telefono &&
          other.direccion == this.direccion &&
          other.latitud == this.latitud &&
          other.longitud == this.longitud &&
          other.fotoCasaPath == this.fotoCasaPath &&
          other.notas == this.notas &&
          other.activo == this.activo);
}

class ClientesCompanion extends UpdateCompanion<Cliente> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String?> telefono;
  final Value<String?> direccion;
  final Value<double?> latitud;
  final Value<double?> longitud;
  final Value<String?> fotoCasaPath;
  final Value<String?> notas;
  final Value<bool> activo;
  const ClientesCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.telefono = const Value.absent(),
    this.direccion = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.fotoCasaPath = const Value.absent(),
    this.notas = const Value.absent(),
    this.activo = const Value.absent(),
  });
  ClientesCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.telefono = const Value.absent(),
    this.direccion = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.fotoCasaPath = const Value.absent(),
    this.notas = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<Cliente> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? telefono,
    Expression<String>? direccion,
    Expression<double>? latitud,
    Expression<double>? longitud,
    Expression<String>? fotoCasaPath,
    Expression<String>? notas,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (telefono != null) 'telefono': telefono,
      if (direccion != null) 'direccion': direccion,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      if (fotoCasaPath != null) 'foto_casa_path': fotoCasaPath,
      if (notas != null) 'notas': notas,
      if (activo != null) 'activo': activo,
    });
  }

  ClientesCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String?>? telefono,
    Value<String?>? direccion,
    Value<double?>? latitud,
    Value<double?>? longitud,
    Value<String?>? fotoCasaPath,
    Value<String?>? notas,
    Value<bool>? activo,
  }) {
    return ClientesCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      telefono: telefono ?? this.telefono,
      direccion: direccion ?? this.direccion,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
      fotoCasaPath: fotoCasaPath ?? this.fotoCasaPath,
      notas: notas ?? this.notas,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (direccion.present) {
      map['direccion'] = Variable<String>(direccion.value);
    }
    if (latitud.present) {
      map['latitud'] = Variable<double>(latitud.value);
    }
    if (longitud.present) {
      map['longitud'] = Variable<double>(longitud.value);
    }
    if (fotoCasaPath.present) {
      map['foto_casa_path'] = Variable<String>(fotoCasaPath.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('direccion: $direccion, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('fotoCasaPath: $fotoCasaPath, ')
          ..write('notas: $notas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $TareasCatalogoTable extends TareasCatalogo
    with TableInfo<$TareasCatalogoTable, TareasCatalogoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TareasCatalogoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('🌿'),
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF2FB372),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoCobro, int> tipoCobro =
      GeneratedColumn<int>(
        'tipo_cobro',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(TipoCobro.horas.index),
      ).withConverter<TipoCobro>($TareasCatalogoTable.$convertertipoCobro);
  static const VerificationMeta _tarifaDefectoMeta = const VerificationMeta(
    'tarifaDefecto',
  );
  @override
  late final GeneratedColumn<double> tarifaDefecto = GeneratedColumn<double>(
    'tarifa_defecto',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracionMinMeta = const VerificationMeta(
    'duracionMin',
  );
  @override
  late final GeneratedColumn<int> duracionMin = GeneratedColumn<int>(
    'duracion_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _llevarRestosMeta = const VerificationMeta(
    'llevarRestos',
  );
  @override
  late final GeneratedColumn<bool> llevarRestos = GeneratedColumn<bool>(
    'llevar_restos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("llevar_restos" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _precioRestosMeta = const VerificationMeta(
    'precioRestos',
  );
  @override
  late final GeneratedColumn<double> precioRestos = GeneratedColumn<double>(
    'precio_restos',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _precioTotalDefectoMeta =
      const VerificationMeta('precioTotalDefecto');
  @override
  late final GeneratedColumn<double> precioTotalDefecto =
      GeneratedColumn<double>(
        'precio_total_defecto',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    icono,
    color,
    tipoCobro,
    tarifaDefecto,
    duracionMin,
    llevarRestos,
    precioRestos,
    precioTotalDefecto,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tareas_catalogo';
  @override
  VerificationContext validateIntegrity(
    Insertable<TareasCatalogoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('tarifa_defecto')) {
      context.handle(
        _tarifaDefectoMeta,
        tarifaDefecto.isAcceptableOrUnknown(
          data['tarifa_defecto']!,
          _tarifaDefectoMeta,
        ),
      );
    }
    if (data.containsKey('duracion_min')) {
      context.handle(
        _duracionMinMeta,
        duracionMin.isAcceptableOrUnknown(
          data['duracion_min']!,
          _duracionMinMeta,
        ),
      );
    }
    if (data.containsKey('llevar_restos')) {
      context.handle(
        _llevarRestosMeta,
        llevarRestos.isAcceptableOrUnknown(
          data['llevar_restos']!,
          _llevarRestosMeta,
        ),
      );
    }
    if (data.containsKey('precio_restos')) {
      context.handle(
        _precioRestosMeta,
        precioRestos.isAcceptableOrUnknown(
          data['precio_restos']!,
          _precioRestosMeta,
        ),
      );
    }
    if (data.containsKey('precio_total_defecto')) {
      context.handle(
        _precioTotalDefectoMeta,
        precioTotalDefecto.isAcceptableOrUnknown(
          data['precio_total_defecto']!,
          _precioTotalDefectoMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TareasCatalogoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TareasCatalogoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      tipoCobro: $TareasCatalogoTable.$convertertipoCobro.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}tipo_cobro'],
        )!,
      ),
      tarifaDefecto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tarifa_defecto'],
      ),
      duracionMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracion_min'],
      )!,
      llevarRestos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}llevar_restos'],
      )!,
      precioRestos: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_restos'],
      ),
      precioTotalDefecto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_total_defecto'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $TareasCatalogoTable createAlias(String alias) {
    return $TareasCatalogoTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCobro, int, int> $convertertipoCobro =
      const EnumIndexConverter<TipoCobro>(TipoCobro.values);
}

class TareasCatalogoData extends DataClass
    implements Insertable<TareasCatalogoData> {
  final int id;
  final String nombre;
  final String icono;
  final int color;
  final TipoCobro tipoCobro;
  final double? tarifaDefecto;
  final int duracionMin;
  final bool llevarRestos;
  final double? precioRestos;
  final double? precioTotalDefecto;
  final bool activo;
  const TareasCatalogoData({
    required this.id,
    required this.nombre,
    required this.icono,
    required this.color,
    required this.tipoCobro,
    this.tarifaDefecto,
    required this.duracionMin,
    required this.llevarRestos,
    this.precioRestos,
    this.precioTotalDefecto,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['icono'] = Variable<String>(icono);
    map['color'] = Variable<int>(color);
    {
      map['tipo_cobro'] = Variable<int>(
        $TareasCatalogoTable.$convertertipoCobro.toSql(tipoCobro),
      );
    }
    if (!nullToAbsent || tarifaDefecto != null) {
      map['tarifa_defecto'] = Variable<double>(tarifaDefecto);
    }
    map['duracion_min'] = Variable<int>(duracionMin);
    map['llevar_restos'] = Variable<bool>(llevarRestos);
    if (!nullToAbsent || precioRestos != null) {
      map['precio_restos'] = Variable<double>(precioRestos);
    }
    if (!nullToAbsent || precioTotalDefecto != null) {
      map['precio_total_defecto'] = Variable<double>(precioTotalDefecto);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  TareasCatalogoCompanion toCompanion(bool nullToAbsent) {
    return TareasCatalogoCompanion(
      id: Value(id),
      nombre: Value(nombre),
      icono: Value(icono),
      color: Value(color),
      tipoCobro: Value(tipoCobro),
      tarifaDefecto: tarifaDefecto == null && nullToAbsent
          ? const Value.absent()
          : Value(tarifaDefecto),
      duracionMin: Value(duracionMin),
      llevarRestos: Value(llevarRestos),
      precioRestos: precioRestos == null && nullToAbsent
          ? const Value.absent()
          : Value(precioRestos),
      precioTotalDefecto: precioTotalDefecto == null && nullToAbsent
          ? const Value.absent()
          : Value(precioTotalDefecto),
      activo: Value(activo),
    );
  }

  factory TareasCatalogoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TareasCatalogoData(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String>(json['icono']),
      color: serializer.fromJson<int>(json['color']),
      tipoCobro: $TareasCatalogoTable.$convertertipoCobro.fromJson(
        serializer.fromJson<int>(json['tipoCobro']),
      ),
      tarifaDefecto: serializer.fromJson<double?>(json['tarifaDefecto']),
      duracionMin: serializer.fromJson<int>(json['duracionMin']),
      llevarRestos: serializer.fromJson<bool>(json['llevarRestos']),
      precioRestos: serializer.fromJson<double?>(json['precioRestos']),
      precioTotalDefecto: serializer.fromJson<double?>(
        json['precioTotalDefecto'],
      ),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String>(icono),
      'color': serializer.toJson<int>(color),
      'tipoCobro': serializer.toJson<int>(
        $TareasCatalogoTable.$convertertipoCobro.toJson(tipoCobro),
      ),
      'tarifaDefecto': serializer.toJson<double?>(tarifaDefecto),
      'duracionMin': serializer.toJson<int>(duracionMin),
      'llevarRestos': serializer.toJson<bool>(llevarRestos),
      'precioRestos': serializer.toJson<double?>(precioRestos),
      'precioTotalDefecto': serializer.toJson<double?>(precioTotalDefecto),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  TareasCatalogoData copyWith({
    int? id,
    String? nombre,
    String? icono,
    int? color,
    TipoCobro? tipoCobro,
    Value<double?> tarifaDefecto = const Value.absent(),
    int? duracionMin,
    bool? llevarRestos,
    Value<double?> precioRestos = const Value.absent(),
    Value<double?> precioTotalDefecto = const Value.absent(),
    bool? activo,
  }) => TareasCatalogoData(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    icono: icono ?? this.icono,
    color: color ?? this.color,
    tipoCobro: tipoCobro ?? this.tipoCobro,
    tarifaDefecto: tarifaDefecto.present
        ? tarifaDefecto.value
        : this.tarifaDefecto,
    duracionMin: duracionMin ?? this.duracionMin,
    llevarRestos: llevarRestos ?? this.llevarRestos,
    precioRestos: precioRestos.present ? precioRestos.value : this.precioRestos,
    precioTotalDefecto: precioTotalDefecto.present
        ? precioTotalDefecto.value
        : this.precioTotalDefecto,
    activo: activo ?? this.activo,
  );
  TareasCatalogoData copyWithCompanion(TareasCatalogoCompanion data) {
    return TareasCatalogoData(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      tipoCobro: data.tipoCobro.present ? data.tipoCobro.value : this.tipoCobro,
      tarifaDefecto: data.tarifaDefecto.present
          ? data.tarifaDefecto.value
          : this.tarifaDefecto,
      duracionMin: data.duracionMin.present
          ? data.duracionMin.value
          : this.duracionMin,
      llevarRestos: data.llevarRestos.present
          ? data.llevarRestos.value
          : this.llevarRestos,
      precioRestos: data.precioRestos.present
          ? data.precioRestos.value
          : this.precioRestos,
      precioTotalDefecto: data.precioTotalDefecto.present
          ? data.precioTotalDefecto.value
          : this.precioTotalDefecto,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TareasCatalogoData(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('tipoCobro: $tipoCobro, ')
          ..write('tarifaDefecto: $tarifaDefecto, ')
          ..write('duracionMin: $duracionMin, ')
          ..write('llevarRestos: $llevarRestos, ')
          ..write('precioRestos: $precioRestos, ')
          ..write('precioTotalDefecto: $precioTotalDefecto, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    icono,
    color,
    tipoCobro,
    tarifaDefecto,
    duracionMin,
    llevarRestos,
    precioRestos,
    precioTotalDefecto,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TareasCatalogoData &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.tipoCobro == this.tipoCobro &&
          other.tarifaDefecto == this.tarifaDefecto &&
          other.duracionMin == this.duracionMin &&
          other.llevarRestos == this.llevarRestos &&
          other.precioRestos == this.precioRestos &&
          other.precioTotalDefecto == this.precioTotalDefecto &&
          other.activo == this.activo);
}

class TareasCatalogoCompanion extends UpdateCompanion<TareasCatalogoData> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> icono;
  final Value<int> color;
  final Value<TipoCobro> tipoCobro;
  final Value<double?> tarifaDefecto;
  final Value<int> duracionMin;
  final Value<bool> llevarRestos;
  final Value<double?> precioRestos;
  final Value<double?> precioTotalDefecto;
  final Value<bool> activo;
  const TareasCatalogoCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.tipoCobro = const Value.absent(),
    this.tarifaDefecto = const Value.absent(),
    this.duracionMin = const Value.absent(),
    this.llevarRestos = const Value.absent(),
    this.precioRestos = const Value.absent(),
    this.precioTotalDefecto = const Value.absent(),
    this.activo = const Value.absent(),
  });
  TareasCatalogoCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.tipoCobro = const Value.absent(),
    this.tarifaDefecto = const Value.absent(),
    this.duracionMin = const Value.absent(),
    this.llevarRestos = const Value.absent(),
    this.precioRestos = const Value.absent(),
    this.precioTotalDefecto = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<TareasCatalogoData> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<int>? color,
    Expression<int>? tipoCobro,
    Expression<double>? tarifaDefecto,
    Expression<int>? duracionMin,
    Expression<bool>? llevarRestos,
    Expression<double>? precioRestos,
    Expression<double>? precioTotalDefecto,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (tipoCobro != null) 'tipo_cobro': tipoCobro,
      if (tarifaDefecto != null) 'tarifa_defecto': tarifaDefecto,
      if (duracionMin != null) 'duracion_min': duracionMin,
      if (llevarRestos != null) 'llevar_restos': llevarRestos,
      if (precioRestos != null) 'precio_restos': precioRestos,
      if (precioTotalDefecto != null)
        'precio_total_defecto': precioTotalDefecto,
      if (activo != null) 'activo': activo,
    });
  }

  TareasCatalogoCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? icono,
    Value<int>? color,
    Value<TipoCobro>? tipoCobro,
    Value<double?>? tarifaDefecto,
    Value<int>? duracionMin,
    Value<bool>? llevarRestos,
    Value<double?>? precioRestos,
    Value<double?>? precioTotalDefecto,
    Value<bool>? activo,
  }) {
    return TareasCatalogoCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      tipoCobro: tipoCobro ?? this.tipoCobro,
      tarifaDefecto: tarifaDefecto ?? this.tarifaDefecto,
      duracionMin: duracionMin ?? this.duracionMin,
      llevarRestos: llevarRestos ?? this.llevarRestos,
      precioRestos: precioRestos ?? this.precioRestos,
      precioTotalDefecto: precioTotalDefecto ?? this.precioTotalDefecto,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (tipoCobro.present) {
      map['tipo_cobro'] = Variable<int>(
        $TareasCatalogoTable.$convertertipoCobro.toSql(tipoCobro.value),
      );
    }
    if (tarifaDefecto.present) {
      map['tarifa_defecto'] = Variable<double>(tarifaDefecto.value);
    }
    if (duracionMin.present) {
      map['duracion_min'] = Variable<int>(duracionMin.value);
    }
    if (llevarRestos.present) {
      map['llevar_restos'] = Variable<bool>(llevarRestos.value);
    }
    if (precioRestos.present) {
      map['precio_restos'] = Variable<double>(precioRestos.value);
    }
    if (precioTotalDefecto.present) {
      map['precio_total_defecto'] = Variable<double>(precioTotalDefecto.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TareasCatalogoCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('tipoCobro: $tipoCobro, ')
          ..write('tarifaDefecto: $tarifaDefecto, ')
          ..write('duracionMin: $duracionMin, ')
          ..write('llevarRestos: $llevarRestos, ')
          ..write('precioRestos: $precioRestos, ')
          ..write('precioTotalDefecto: $precioTotalDefecto, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $HerramientasTable extends Herramientas
    with TableInfo<$HerramientasTable, Herramienta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HerramientasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiereMantenimientoMeta =
      const VerificationMeta('requiereMantenimiento');
  @override
  late final GeneratedColumn<bool> requiereMantenimiento =
      GeneratedColumn<bool>(
        'requiere_mantenimiento',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("requiere_mantenimiento" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _horasTotalesMeta = const VerificationMeta(
    'horasTotales',
  );
  @override
  late final GeneratedColumn<double> horasTotales = GeneratedColumn<double>(
    'horas_totales',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _horasDesdeRevisionMeta =
      const VerificationMeta('horasDesdeRevision');
  @override
  late final GeneratedColumn<double> horasDesdeRevision =
      GeneratedColumn<double>(
        'horas_desde_revision',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _intervaloHorasMeta = const VerificationMeta(
    'intervaloHoras',
  );
  @override
  late final GeneratedColumn<int> intervaloHoras = GeneratedColumn<int>(
    'intervalo_horas',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ultimaRevisionMeta = const VerificationMeta(
    'ultimaRevision',
  );
  @override
  late final GeneratedColumn<DateTime> ultimaRevision =
      GeneratedColumn<DateTime>(
        'ultima_revision',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notasTecnicasMeta = const VerificationMeta(
    'notasTecnicas',
  );
  @override
  late final GeneratedColumn<String> notasTecnicas = GeneratedColumn<String>(
    'notas_tecnicas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    requiereMantenimiento,
    horasTotales,
    horasDesdeRevision,
    intervaloHoras,
    ultimaRevision,
    notasTecnicas,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'herramientas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Herramienta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('requiere_mantenimiento')) {
      context.handle(
        _requiereMantenimientoMeta,
        requiereMantenimiento.isAcceptableOrUnknown(
          data['requiere_mantenimiento']!,
          _requiereMantenimientoMeta,
        ),
      );
    }
    if (data.containsKey('horas_totales')) {
      context.handle(
        _horasTotalesMeta,
        horasTotales.isAcceptableOrUnknown(
          data['horas_totales']!,
          _horasTotalesMeta,
        ),
      );
    }
    if (data.containsKey('horas_desde_revision')) {
      context.handle(
        _horasDesdeRevisionMeta,
        horasDesdeRevision.isAcceptableOrUnknown(
          data['horas_desde_revision']!,
          _horasDesdeRevisionMeta,
        ),
      );
    }
    if (data.containsKey('intervalo_horas')) {
      context.handle(
        _intervaloHorasMeta,
        intervaloHoras.isAcceptableOrUnknown(
          data['intervalo_horas']!,
          _intervaloHorasMeta,
        ),
      );
    }
    if (data.containsKey('ultima_revision')) {
      context.handle(
        _ultimaRevisionMeta,
        ultimaRevision.isAcceptableOrUnknown(
          data['ultima_revision']!,
          _ultimaRevisionMeta,
        ),
      );
    }
    if (data.containsKey('notas_tecnicas')) {
      context.handle(
        _notasTecnicasMeta,
        notasTecnicas.isAcceptableOrUnknown(
          data['notas_tecnicas']!,
          _notasTecnicasMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Herramienta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Herramienta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      requiereMantenimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requiere_mantenimiento'],
      )!,
      horasTotales: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horas_totales'],
      )!,
      horasDesdeRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horas_desde_revision'],
      )!,
      intervaloHoras: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intervalo_horas'],
      ),
      ultimaRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultima_revision'],
      ),
      notasTecnicas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas_tecnicas'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $HerramientasTable createAlias(String alias) {
    return $HerramientasTable(attachedDatabase, alias);
  }
}

class Herramienta extends DataClass implements Insertable<Herramienta> {
  final int id;
  final String nombre;
  final bool requiereMantenimiento;
  final double horasTotales;
  final double horasDesdeRevision;
  final int? intervaloHoras;
  final DateTime? ultimaRevision;
  final String? notasTecnicas;
  final bool activo;
  const Herramienta({
    required this.id,
    required this.nombre,
    required this.requiereMantenimiento,
    required this.horasTotales,
    required this.horasDesdeRevision,
    this.intervaloHoras,
    this.ultimaRevision,
    this.notasTecnicas,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['requiere_mantenimiento'] = Variable<bool>(requiereMantenimiento);
    map['horas_totales'] = Variable<double>(horasTotales);
    map['horas_desde_revision'] = Variable<double>(horasDesdeRevision);
    if (!nullToAbsent || intervaloHoras != null) {
      map['intervalo_horas'] = Variable<int>(intervaloHoras);
    }
    if (!nullToAbsent || ultimaRevision != null) {
      map['ultima_revision'] = Variable<DateTime>(ultimaRevision);
    }
    if (!nullToAbsent || notasTecnicas != null) {
      map['notas_tecnicas'] = Variable<String>(notasTecnicas);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  HerramientasCompanion toCompanion(bool nullToAbsent) {
    return HerramientasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      requiereMantenimiento: Value(requiereMantenimiento),
      horasTotales: Value(horasTotales),
      horasDesdeRevision: Value(horasDesdeRevision),
      intervaloHoras: intervaloHoras == null && nullToAbsent
          ? const Value.absent()
          : Value(intervaloHoras),
      ultimaRevision: ultimaRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimaRevision),
      notasTecnicas: notasTecnicas == null && nullToAbsent
          ? const Value.absent()
          : Value(notasTecnicas),
      activo: Value(activo),
    );
  }

  factory Herramienta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Herramienta(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      requiereMantenimiento: serializer.fromJson<bool>(
        json['requiereMantenimiento'],
      ),
      horasTotales: serializer.fromJson<double>(json['horasTotales']),
      horasDesdeRevision: serializer.fromJson<double>(
        json['horasDesdeRevision'],
      ),
      intervaloHoras: serializer.fromJson<int?>(json['intervaloHoras']),
      ultimaRevision: serializer.fromJson<DateTime?>(json['ultimaRevision']),
      notasTecnicas: serializer.fromJson<String?>(json['notasTecnicas']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'requiereMantenimiento': serializer.toJson<bool>(requiereMantenimiento),
      'horasTotales': serializer.toJson<double>(horasTotales),
      'horasDesdeRevision': serializer.toJson<double>(horasDesdeRevision),
      'intervaloHoras': serializer.toJson<int?>(intervaloHoras),
      'ultimaRevision': serializer.toJson<DateTime?>(ultimaRevision),
      'notasTecnicas': serializer.toJson<String?>(notasTecnicas),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  Herramienta copyWith({
    int? id,
    String? nombre,
    bool? requiereMantenimiento,
    double? horasTotales,
    double? horasDesdeRevision,
    Value<int?> intervaloHoras = const Value.absent(),
    Value<DateTime?> ultimaRevision = const Value.absent(),
    Value<String?> notasTecnicas = const Value.absent(),
    bool? activo,
  }) => Herramienta(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    requiereMantenimiento: requiereMantenimiento ?? this.requiereMantenimiento,
    horasTotales: horasTotales ?? this.horasTotales,
    horasDesdeRevision: horasDesdeRevision ?? this.horasDesdeRevision,
    intervaloHoras: intervaloHoras.present
        ? intervaloHoras.value
        : this.intervaloHoras,
    ultimaRevision: ultimaRevision.present
        ? ultimaRevision.value
        : this.ultimaRevision,
    notasTecnicas: notasTecnicas.present
        ? notasTecnicas.value
        : this.notasTecnicas,
    activo: activo ?? this.activo,
  );
  Herramienta copyWithCompanion(HerramientasCompanion data) {
    return Herramienta(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      requiereMantenimiento: data.requiereMantenimiento.present
          ? data.requiereMantenimiento.value
          : this.requiereMantenimiento,
      horasTotales: data.horasTotales.present
          ? data.horasTotales.value
          : this.horasTotales,
      horasDesdeRevision: data.horasDesdeRevision.present
          ? data.horasDesdeRevision.value
          : this.horasDesdeRevision,
      intervaloHoras: data.intervaloHoras.present
          ? data.intervaloHoras.value
          : this.intervaloHoras,
      ultimaRevision: data.ultimaRevision.present
          ? data.ultimaRevision.value
          : this.ultimaRevision,
      notasTecnicas: data.notasTecnicas.present
          ? data.notasTecnicas.value
          : this.notasTecnicas,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Herramienta(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('requiereMantenimiento: $requiereMantenimiento, ')
          ..write('horasTotales: $horasTotales, ')
          ..write('horasDesdeRevision: $horasDesdeRevision, ')
          ..write('intervaloHoras: $intervaloHoras, ')
          ..write('ultimaRevision: $ultimaRevision, ')
          ..write('notasTecnicas: $notasTecnicas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    requiereMantenimiento,
    horasTotales,
    horasDesdeRevision,
    intervaloHoras,
    ultimaRevision,
    notasTecnicas,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Herramienta &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.requiereMantenimiento == this.requiereMantenimiento &&
          other.horasTotales == this.horasTotales &&
          other.horasDesdeRevision == this.horasDesdeRevision &&
          other.intervaloHoras == this.intervaloHoras &&
          other.ultimaRevision == this.ultimaRevision &&
          other.notasTecnicas == this.notasTecnicas &&
          other.activo == this.activo);
}

class HerramientasCompanion extends UpdateCompanion<Herramienta> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<bool> requiereMantenimiento;
  final Value<double> horasTotales;
  final Value<double> horasDesdeRevision;
  final Value<int?> intervaloHoras;
  final Value<DateTime?> ultimaRevision;
  final Value<String?> notasTecnicas;
  final Value<bool> activo;
  const HerramientasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.requiereMantenimiento = const Value.absent(),
    this.horasTotales = const Value.absent(),
    this.horasDesdeRevision = const Value.absent(),
    this.intervaloHoras = const Value.absent(),
    this.ultimaRevision = const Value.absent(),
    this.notasTecnicas = const Value.absent(),
    this.activo = const Value.absent(),
  });
  HerramientasCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.requiereMantenimiento = const Value.absent(),
    this.horasTotales = const Value.absent(),
    this.horasDesdeRevision = const Value.absent(),
    this.intervaloHoras = const Value.absent(),
    this.ultimaRevision = const Value.absent(),
    this.notasTecnicas = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<Herramienta> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<bool>? requiereMantenimiento,
    Expression<double>? horasTotales,
    Expression<double>? horasDesdeRevision,
    Expression<int>? intervaloHoras,
    Expression<DateTime>? ultimaRevision,
    Expression<String>? notasTecnicas,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (requiereMantenimiento != null)
        'requiere_mantenimiento': requiereMantenimiento,
      if (horasTotales != null) 'horas_totales': horasTotales,
      if (horasDesdeRevision != null)
        'horas_desde_revision': horasDesdeRevision,
      if (intervaloHoras != null) 'intervalo_horas': intervaloHoras,
      if (ultimaRevision != null) 'ultima_revision': ultimaRevision,
      if (notasTecnicas != null) 'notas_tecnicas': notasTecnicas,
      if (activo != null) 'activo': activo,
    });
  }

  HerramientasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<bool>? requiereMantenimiento,
    Value<double>? horasTotales,
    Value<double>? horasDesdeRevision,
    Value<int?>? intervaloHoras,
    Value<DateTime?>? ultimaRevision,
    Value<String?>? notasTecnicas,
    Value<bool>? activo,
  }) {
    return HerramientasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      requiereMantenimiento:
          requiereMantenimiento ?? this.requiereMantenimiento,
      horasTotales: horasTotales ?? this.horasTotales,
      horasDesdeRevision: horasDesdeRevision ?? this.horasDesdeRevision,
      intervaloHoras: intervaloHoras ?? this.intervaloHoras,
      ultimaRevision: ultimaRevision ?? this.ultimaRevision,
      notasTecnicas: notasTecnicas ?? this.notasTecnicas,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (requiereMantenimiento.present) {
      map['requiere_mantenimiento'] = Variable<bool>(
        requiereMantenimiento.value,
      );
    }
    if (horasTotales.present) {
      map['horas_totales'] = Variable<double>(horasTotales.value);
    }
    if (horasDesdeRevision.present) {
      map['horas_desde_revision'] = Variable<double>(horasDesdeRevision.value);
    }
    if (intervaloHoras.present) {
      map['intervalo_horas'] = Variable<int>(intervaloHoras.value);
    }
    if (ultimaRevision.present) {
      map['ultima_revision'] = Variable<DateTime>(ultimaRevision.value);
    }
    if (notasTecnicas.present) {
      map['notas_tecnicas'] = Variable<String>(notasTecnicas.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HerramientasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('requiereMantenimiento: $requiereMantenimiento, ')
          ..write('horasTotales: $horasTotales, ')
          ..write('horasDesdeRevision: $horasDesdeRevision, ')
          ..write('intervaloHoras: $intervaloHoras, ')
          ..write('ultimaRevision: $ultimaRevision, ')
          ..write('notasTecnicas: $notasTecnicas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $AyudantesTable extends Ayudantes
    with TableInfo<$AyudantesTable, Ayudante> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AyudantesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tarifaHoraMeta = const VerificationMeta(
    'tarifaHora',
  );
  @override
  late final GeneratedColumn<double> tarifaHora = GeneratedColumn<double>(
    'tarifa_hora',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valoracionMeta = const VerificationMeta(
    'valoracion',
  );
  @override
  late final GeneratedColumn<int> valoracion = GeneratedColumn<int>(
    'valoracion',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    telefono,
    tarifaHora,
    valoracion,
    notas,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ayudantes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ayudante> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('tarifa_hora')) {
      context.handle(
        _tarifaHoraMeta,
        tarifaHora.isAcceptableOrUnknown(data['tarifa_hora']!, _tarifaHoraMeta),
      );
    }
    if (data.containsKey('valoracion')) {
      context.handle(
        _valoracionMeta,
        valoracion.isAcceptableOrUnknown(data['valoracion']!, _valoracionMeta),
      );
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ayudante map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ayudante(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      tarifaHora: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tarifa_hora'],
      ),
      valoracion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valoracion'],
      ),
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $AyudantesTable createAlias(String alias) {
    return $AyudantesTable(attachedDatabase, alias);
  }
}

class Ayudante extends DataClass implements Insertable<Ayudante> {
  final int id;
  final String nombre;
  final String? telefono;
  final double? tarifaHora;
  final int? valoracion;
  final String? notas;
  final bool activo;
  const Ayudante({
    required this.id,
    required this.nombre,
    this.telefono,
    this.tarifaHora,
    this.valoracion,
    this.notas,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    if (!nullToAbsent || tarifaHora != null) {
      map['tarifa_hora'] = Variable<double>(tarifaHora);
    }
    if (!nullToAbsent || valoracion != null) {
      map['valoracion'] = Variable<int>(valoracion);
    }
    if (!nullToAbsent || notas != null) {
      map['notas'] = Variable<String>(notas);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  AyudantesCompanion toCompanion(bool nullToAbsent) {
    return AyudantesCompanion(
      id: Value(id),
      nombre: Value(nombre),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      tarifaHora: tarifaHora == null && nullToAbsent
          ? const Value.absent()
          : Value(tarifaHora),
      valoracion: valoracion == null && nullToAbsent
          ? const Value.absent()
          : Value(valoracion),
      notas: notas == null && nullToAbsent
          ? const Value.absent()
          : Value(notas),
      activo: Value(activo),
    );
  }

  factory Ayudante.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ayudante(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      tarifaHora: serializer.fromJson<double?>(json['tarifaHora']),
      valoracion: serializer.fromJson<int?>(json['valoracion']),
      notas: serializer.fromJson<String?>(json['notas']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'telefono': serializer.toJson<String?>(telefono),
      'tarifaHora': serializer.toJson<double?>(tarifaHora),
      'valoracion': serializer.toJson<int?>(valoracion),
      'notas': serializer.toJson<String?>(notas),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  Ayudante copyWith({
    int? id,
    String? nombre,
    Value<String?> telefono = const Value.absent(),
    Value<double?> tarifaHora = const Value.absent(),
    Value<int?> valoracion = const Value.absent(),
    Value<String?> notas = const Value.absent(),
    bool? activo,
  }) => Ayudante(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    telefono: telefono.present ? telefono.value : this.telefono,
    tarifaHora: tarifaHora.present ? tarifaHora.value : this.tarifaHora,
    valoracion: valoracion.present ? valoracion.value : this.valoracion,
    notas: notas.present ? notas.value : this.notas,
    activo: activo ?? this.activo,
  );
  Ayudante copyWithCompanion(AyudantesCompanion data) {
    return Ayudante(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      tarifaHora: data.tarifaHora.present
          ? data.tarifaHora.value
          : this.tarifaHora,
      valoracion: data.valoracion.present
          ? data.valoracion.value
          : this.valoracion,
      notas: data.notas.present ? data.notas.value : this.notas,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ayudante(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('tarifaHora: $tarifaHora, ')
          ..write('valoracion: $valoracion, ')
          ..write('notas: $notas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nombre, telefono, tarifaHora, valoracion, notas, activo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ayudante &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.telefono == this.telefono &&
          other.tarifaHora == this.tarifaHora &&
          other.valoracion == this.valoracion &&
          other.notas == this.notas &&
          other.activo == this.activo);
}

class AyudantesCompanion extends UpdateCompanion<Ayudante> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String?> telefono;
  final Value<double?> tarifaHora;
  final Value<int?> valoracion;
  final Value<String?> notas;
  final Value<bool> activo;
  const AyudantesCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.telefono = const Value.absent(),
    this.tarifaHora = const Value.absent(),
    this.valoracion = const Value.absent(),
    this.notas = const Value.absent(),
    this.activo = const Value.absent(),
  });
  AyudantesCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.telefono = const Value.absent(),
    this.tarifaHora = const Value.absent(),
    this.valoracion = const Value.absent(),
    this.notas = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<Ayudante> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? telefono,
    Expression<double>? tarifaHora,
    Expression<int>? valoracion,
    Expression<String>? notas,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (telefono != null) 'telefono': telefono,
      if (tarifaHora != null) 'tarifa_hora': tarifaHora,
      if (valoracion != null) 'valoracion': valoracion,
      if (notas != null) 'notas': notas,
      if (activo != null) 'activo': activo,
    });
  }

  AyudantesCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String?>? telefono,
    Value<double?>? tarifaHora,
    Value<int?>? valoracion,
    Value<String?>? notas,
    Value<bool>? activo,
  }) {
    return AyudantesCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      telefono: telefono ?? this.telefono,
      tarifaHora: tarifaHora ?? this.tarifaHora,
      valoracion: valoracion ?? this.valoracion,
      notas: notas ?? this.notas,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (tarifaHora.present) {
      map['tarifa_hora'] = Variable<double>(tarifaHora.value);
    }
    if (valoracion.present) {
      map['valoracion'] = Variable<int>(valoracion.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AyudantesCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('tarifaHora: $tarifaHora, ')
          ..write('valoracion: $valoracion, ')
          ..write('notas: $notas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $CitasTable extends Citas with TableInfo<$CitasTable, Cita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id)',
    ),
  );
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<DateTime> fechaInicio = GeneratedColumn<DateTime>(
    'fecha_inicio',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaFinMeta = const VerificationMeta(
    'fechaFin',
  );
  @override
  late final GeneratedColumn<DateTime> fechaFin = GeneratedColumn<DateTime>(
    'fecha_fin',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _duracionRealMinMeta = const VerificationMeta(
    'duracionRealMin',
  );
  @override
  late final GeneratedColumn<int> duracionRealMin = GeneratedColumn<int>(
    'duracion_real_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstadoCita, int> estado =
      GeneratedColumn<int>(
        'estado',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(EstadoCita.pendiente.index),
      ).withConverter<EstadoCita>($CitasTable.$converterestado);
  static const VerificationMeta _llevarRestosMeta = const VerificationMeta(
    'llevarRestos',
  );
  @override
  late final GeneratedColumn<bool> llevarRestos = GeneratedColumn<bool>(
    'llevar_restos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("llevar_restos" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _precioRestosMeta = const VerificationMeta(
    'precioRestos',
  );
  @override
  late final GeneratedColumn<double> precioRestos = GeneratedColumn<double>(
    'precio_restos',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importeFinalMeta = const VerificationMeta(
    'importeFinal',
  );
  @override
  late final GeneratedColumn<double> importeFinal = GeneratedColumn<double>(
    'importe_final',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaCobroMeta = const VerificationMeta(
    'fechaCobro',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCobro = GeneratedColumn<DateTime>(
    'fecha_cobro',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clienteId,
    fechaInicio,
    fechaFin,
    duracionRealMin,
    estado,
    llevarRestos,
    precioRestos,
    importeFinal,
    fechaCobro,
    notas,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'citas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cita> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    if (data.containsKey('fecha_fin')) {
      context.handle(
        _fechaFinMeta,
        fechaFin.isAcceptableOrUnknown(data['fecha_fin']!, _fechaFinMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaFinMeta);
    }
    if (data.containsKey('duracion_real_min')) {
      context.handle(
        _duracionRealMinMeta,
        duracionRealMin.isAcceptableOrUnknown(
          data['duracion_real_min']!,
          _duracionRealMinMeta,
        ),
      );
    }
    if (data.containsKey('llevar_restos')) {
      context.handle(
        _llevarRestosMeta,
        llevarRestos.isAcceptableOrUnknown(
          data['llevar_restos']!,
          _llevarRestosMeta,
        ),
      );
    }
    if (data.containsKey('precio_restos')) {
      context.handle(
        _precioRestosMeta,
        precioRestos.isAcceptableOrUnknown(
          data['precio_restos']!,
          _precioRestosMeta,
        ),
      );
    }
    if (data.containsKey('importe_final')) {
      context.handle(
        _importeFinalMeta,
        importeFinal.isAcceptableOrUnknown(
          data['importe_final']!,
          _importeFinalMeta,
        ),
      );
    }
    if (data.containsKey('fecha_cobro')) {
      context.handle(
        _fechaCobroMeta,
        fechaCobro.isAcceptableOrUnknown(data['fecha_cobro']!, _fechaCobroMeta),
      );
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cita(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_inicio'],
      )!,
      fechaFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_fin'],
      )!,
      duracionRealMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracion_real_min'],
      ),
      estado: $CitasTable.$converterestado.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}estado'],
        )!,
      ),
      llevarRestos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}llevar_restos'],
      )!,
      precioRestos: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_restos'],
      ),
      importeFinal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}importe_final'],
      ),
      fechaCobro: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_cobro'],
      ),
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      ),
    );
  }

  @override
  $CitasTable createAlias(String alias) {
    return $CitasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EstadoCita, int, int> $converterestado =
      const EnumIndexConverter<EstadoCita>(EstadoCita.values);
}

class Cita extends DataClass implements Insertable<Cita> {
  final int id;
  final int clienteId;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final int? duracionRealMin;
  final EstadoCita estado;
  final bool llevarRestos;
  final double? precioRestos;
  final double? importeFinal;
  final DateTime? fechaCobro;
  final String? notas;
  const Cita({
    required this.id,
    required this.clienteId,
    required this.fechaInicio,
    required this.fechaFin,
    this.duracionRealMin,
    required this.estado,
    required this.llevarRestos,
    this.precioRestos,
    this.importeFinal,
    this.fechaCobro,
    this.notas,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<int>(clienteId);
    map['fecha_inicio'] = Variable<DateTime>(fechaInicio);
    map['fecha_fin'] = Variable<DateTime>(fechaFin);
    if (!nullToAbsent || duracionRealMin != null) {
      map['duracion_real_min'] = Variable<int>(duracionRealMin);
    }
    {
      map['estado'] = Variable<int>($CitasTable.$converterestado.toSql(estado));
    }
    map['llevar_restos'] = Variable<bool>(llevarRestos);
    if (!nullToAbsent || precioRestos != null) {
      map['precio_restos'] = Variable<double>(precioRestos);
    }
    if (!nullToAbsent || importeFinal != null) {
      map['importe_final'] = Variable<double>(importeFinal);
    }
    if (!nullToAbsent || fechaCobro != null) {
      map['fecha_cobro'] = Variable<DateTime>(fechaCobro);
    }
    if (!nullToAbsent || notas != null) {
      map['notas'] = Variable<String>(notas);
    }
    return map;
  }

  CitasCompanion toCompanion(bool nullToAbsent) {
    return CitasCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      fechaInicio: Value(fechaInicio),
      fechaFin: Value(fechaFin),
      duracionRealMin: duracionRealMin == null && nullToAbsent
          ? const Value.absent()
          : Value(duracionRealMin),
      estado: Value(estado),
      llevarRestos: Value(llevarRestos),
      precioRestos: precioRestos == null && nullToAbsent
          ? const Value.absent()
          : Value(precioRestos),
      importeFinal: importeFinal == null && nullToAbsent
          ? const Value.absent()
          : Value(importeFinal),
      fechaCobro: fechaCobro == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaCobro),
      notas: notas == null && nullToAbsent
          ? const Value.absent()
          : Value(notas),
    );
  }

  factory Cita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cita(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      fechaInicio: serializer.fromJson<DateTime>(json['fechaInicio']),
      fechaFin: serializer.fromJson<DateTime>(json['fechaFin']),
      duracionRealMin: serializer.fromJson<int?>(json['duracionRealMin']),
      estado: $CitasTable.$converterestado.fromJson(
        serializer.fromJson<int>(json['estado']),
      ),
      llevarRestos: serializer.fromJson<bool>(json['llevarRestos']),
      precioRestos: serializer.fromJson<double?>(json['precioRestos']),
      importeFinal: serializer.fromJson<double?>(json['importeFinal']),
      fechaCobro: serializer.fromJson<DateTime?>(json['fechaCobro']),
      notas: serializer.fromJson<String?>(json['notas']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<int>(clienteId),
      'fechaInicio': serializer.toJson<DateTime>(fechaInicio),
      'fechaFin': serializer.toJson<DateTime>(fechaFin),
      'duracionRealMin': serializer.toJson<int?>(duracionRealMin),
      'estado': serializer.toJson<int>(
        $CitasTable.$converterestado.toJson(estado),
      ),
      'llevarRestos': serializer.toJson<bool>(llevarRestos),
      'precioRestos': serializer.toJson<double?>(precioRestos),
      'importeFinal': serializer.toJson<double?>(importeFinal),
      'fechaCobro': serializer.toJson<DateTime?>(fechaCobro),
      'notas': serializer.toJson<String?>(notas),
    };
  }

  Cita copyWith({
    int? id,
    int? clienteId,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    Value<int?> duracionRealMin = const Value.absent(),
    EstadoCita? estado,
    bool? llevarRestos,
    Value<double?> precioRestos = const Value.absent(),
    Value<double?> importeFinal = const Value.absent(),
    Value<DateTime?> fechaCobro = const Value.absent(),
    Value<String?> notas = const Value.absent(),
  }) => Cita(
    id: id ?? this.id,
    clienteId: clienteId ?? this.clienteId,
    fechaInicio: fechaInicio ?? this.fechaInicio,
    fechaFin: fechaFin ?? this.fechaFin,
    duracionRealMin: duracionRealMin.present
        ? duracionRealMin.value
        : this.duracionRealMin,
    estado: estado ?? this.estado,
    llevarRestos: llevarRestos ?? this.llevarRestos,
    precioRestos: precioRestos.present ? precioRestos.value : this.precioRestos,
    importeFinal: importeFinal.present ? importeFinal.value : this.importeFinal,
    fechaCobro: fechaCobro.present ? fechaCobro.value : this.fechaCobro,
    notas: notas.present ? notas.value : this.notas,
  );
  Cita copyWithCompanion(CitasCompanion data) {
    return Cita(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      duracionRealMin: data.duracionRealMin.present
          ? data.duracionRealMin.value
          : this.duracionRealMin,
      estado: data.estado.present ? data.estado.value : this.estado,
      llevarRestos: data.llevarRestos.present
          ? data.llevarRestos.value
          : this.llevarRestos,
      precioRestos: data.precioRestos.present
          ? data.precioRestos.value
          : this.precioRestos,
      importeFinal: data.importeFinal.present
          ? data.importeFinal.value
          : this.importeFinal,
      fechaCobro: data.fechaCobro.present
          ? data.fechaCobro.value
          : this.fechaCobro,
      notas: data.notas.present ? data.notas.value : this.notas,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cita(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('duracionRealMin: $duracionRealMin, ')
          ..write('estado: $estado, ')
          ..write('llevarRestos: $llevarRestos, ')
          ..write('precioRestos: $precioRestos, ')
          ..write('importeFinal: $importeFinal, ')
          ..write('fechaCobro: $fechaCobro, ')
          ..write('notas: $notas')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clienteId,
    fechaInicio,
    fechaFin,
    duracionRealMin,
    estado,
    llevarRestos,
    precioRestos,
    importeFinal,
    fechaCobro,
    notas,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cita &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaFin == this.fechaFin &&
          other.duracionRealMin == this.duracionRealMin &&
          other.estado == this.estado &&
          other.llevarRestos == this.llevarRestos &&
          other.precioRestos == this.precioRestos &&
          other.importeFinal == this.importeFinal &&
          other.fechaCobro == this.fechaCobro &&
          other.notas == this.notas);
}

class CitasCompanion extends UpdateCompanion<Cita> {
  final Value<int> id;
  final Value<int> clienteId;
  final Value<DateTime> fechaInicio;
  final Value<DateTime> fechaFin;
  final Value<int?> duracionRealMin;
  final Value<EstadoCita> estado;
  final Value<bool> llevarRestos;
  final Value<double?> precioRestos;
  final Value<double?> importeFinal;
  final Value<DateTime?> fechaCobro;
  final Value<String?> notas;
  const CitasCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.duracionRealMin = const Value.absent(),
    this.estado = const Value.absent(),
    this.llevarRestos = const Value.absent(),
    this.precioRestos = const Value.absent(),
    this.importeFinal = const Value.absent(),
    this.fechaCobro = const Value.absent(),
    this.notas = const Value.absent(),
  });
  CitasCompanion.insert({
    this.id = const Value.absent(),
    required int clienteId,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    this.duracionRealMin = const Value.absent(),
    this.estado = const Value.absent(),
    this.llevarRestos = const Value.absent(),
    this.precioRestos = const Value.absent(),
    this.importeFinal = const Value.absent(),
    this.fechaCobro = const Value.absent(),
    this.notas = const Value.absent(),
  }) : clienteId = Value(clienteId),
       fechaInicio = Value(fechaInicio),
       fechaFin = Value(fechaFin);
  static Insertable<Cita> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<DateTime>? fechaInicio,
    Expression<DateTime>? fechaFin,
    Expression<int>? duracionRealMin,
    Expression<int>? estado,
    Expression<bool>? llevarRestos,
    Expression<double>? precioRestos,
    Expression<double>? importeFinal,
    Expression<DateTime>? fechaCobro,
    Expression<String>? notas,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (duracionRealMin != null) 'duracion_real_min': duracionRealMin,
      if (estado != null) 'estado': estado,
      if (llevarRestos != null) 'llevar_restos': llevarRestos,
      if (precioRestos != null) 'precio_restos': precioRestos,
      if (importeFinal != null) 'importe_final': importeFinal,
      if (fechaCobro != null) 'fecha_cobro': fechaCobro,
      if (notas != null) 'notas': notas,
    });
  }

  CitasCompanion copyWith({
    Value<int>? id,
    Value<int>? clienteId,
    Value<DateTime>? fechaInicio,
    Value<DateTime>? fechaFin,
    Value<int?>? duracionRealMin,
    Value<EstadoCita>? estado,
    Value<bool>? llevarRestos,
    Value<double?>? precioRestos,
    Value<double?>? importeFinal,
    Value<DateTime?>? fechaCobro,
    Value<String?>? notas,
  }) {
    return CitasCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      duracionRealMin: duracionRealMin ?? this.duracionRealMin,
      estado: estado ?? this.estado,
      llevarRestos: llevarRestos ?? this.llevarRestos,
      precioRestos: precioRestos ?? this.precioRestos,
      importeFinal: importeFinal ?? this.importeFinal,
      fechaCobro: fechaCobro ?? this.fechaCobro,
      notas: notas ?? this.notas,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<DateTime>(fechaInicio.value);
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<DateTime>(fechaFin.value);
    }
    if (duracionRealMin.present) {
      map['duracion_real_min'] = Variable<int>(duracionRealMin.value);
    }
    if (estado.present) {
      map['estado'] = Variable<int>(
        $CitasTable.$converterestado.toSql(estado.value),
      );
    }
    if (llevarRestos.present) {
      map['llevar_restos'] = Variable<bool>(llevarRestos.value);
    }
    if (precioRestos.present) {
      map['precio_restos'] = Variable<double>(precioRestos.value);
    }
    if (importeFinal.present) {
      map['importe_final'] = Variable<double>(importeFinal.value);
    }
    if (fechaCobro.present) {
      map['fecha_cobro'] = Variable<DateTime>(fechaCobro.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitasCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('duracionRealMin: $duracionRealMin, ')
          ..write('estado: $estado, ')
          ..write('llevarRestos: $llevarRestos, ')
          ..write('precioRestos: $precioRestos, ')
          ..write('importeFinal: $importeFinal, ')
          ..write('fechaCobro: $fechaCobro, ')
          ..write('notas: $notas')
          ..write(')'))
        .toString();
  }
}

class $GastosTable extends Gastos with TableInfo<$GastosTable, Gasto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GastosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importeMeta = const VerificationMeta(
    'importe',
  );
  @override
  late final GeneratedColumn<double> importe = GeneratedColumn<double>(
    'importe',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CategoriaGasto, int> categoria =
      GeneratedColumn<int>(
        'categoria',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<CategoriaGasto>($GastosTable.$convertercategoria);
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoTicketPathMeta = const VerificationMeta(
    'fotoTicketPath',
  );
  @override
  late final GeneratedColumn<String> fotoTicketPath = GeneratedColumn<String>(
    'foto_ticket_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citaIdMeta = const VerificationMeta('citaId');
  @override
  late final GeneratedColumn<int> citaId = GeneratedColumn<int>(
    'cita_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES citas (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _herramientaIdMeta = const VerificationMeta(
    'herramientaId',
  );
  @override
  late final GeneratedColumn<int> herramientaId = GeneratedColumn<int>(
    'herramienta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES herramientas (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fecha,
    importe,
    categoria,
    nota,
    fotoTicketPath,
    citaId,
    herramientaId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gastos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Gasto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('importe')) {
      context.handle(
        _importeMeta,
        importe.isAcceptableOrUnknown(data['importe']!, _importeMeta),
      );
    } else if (isInserting) {
      context.missing(_importeMeta);
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    if (data.containsKey('foto_ticket_path')) {
      context.handle(
        _fotoTicketPathMeta,
        fotoTicketPath.isAcceptableOrUnknown(
          data['foto_ticket_path']!,
          _fotoTicketPathMeta,
        ),
      );
    }
    if (data.containsKey('cita_id')) {
      context.handle(
        _citaIdMeta,
        citaId.isAcceptableOrUnknown(data['cita_id']!, _citaIdMeta),
      );
    }
    if (data.containsKey('herramienta_id')) {
      context.handle(
        _herramientaIdMeta,
        herramientaId.isAcceptableOrUnknown(
          data['herramienta_id']!,
          _herramientaIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Gasto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Gasto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      importe: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}importe'],
      )!,
      categoria: $GastosTable.$convertercategoria.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}categoria'],
        )!,
      ),
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      ),
      fotoTicketPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_ticket_path'],
      ),
      citaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cita_id'],
      ),
      herramientaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}herramienta_id'],
      ),
    );
  }

  @override
  $GastosTable createAlias(String alias) {
    return $GastosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CategoriaGasto, int, int> $convertercategoria =
      const EnumIndexConverter<CategoriaGasto>(CategoriaGasto.values);
}

class Gasto extends DataClass implements Insertable<Gasto> {
  final int id;
  final DateTime fecha;
  final double importe;
  final CategoriaGasto categoria;
  final String? nota;
  final String? fotoTicketPath;
  final int? citaId;
  final int? herramientaId;
  const Gasto({
    required this.id,
    required this.fecha,
    required this.importe,
    required this.categoria,
    this.nota,
    this.fotoTicketPath,
    this.citaId,
    this.herramientaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fecha'] = Variable<DateTime>(fecha);
    map['importe'] = Variable<double>(importe);
    {
      map['categoria'] = Variable<int>(
        $GastosTable.$convertercategoria.toSql(categoria),
      );
    }
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    if (!nullToAbsent || fotoTicketPath != null) {
      map['foto_ticket_path'] = Variable<String>(fotoTicketPath);
    }
    if (!nullToAbsent || citaId != null) {
      map['cita_id'] = Variable<int>(citaId);
    }
    if (!nullToAbsent || herramientaId != null) {
      map['herramienta_id'] = Variable<int>(herramientaId);
    }
    return map;
  }

  GastosCompanion toCompanion(bool nullToAbsent) {
    return GastosCompanion(
      id: Value(id),
      fecha: Value(fecha),
      importe: Value(importe),
      categoria: Value(categoria),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
      fotoTicketPath: fotoTicketPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoTicketPath),
      citaId: citaId == null && nullToAbsent
          ? const Value.absent()
          : Value(citaId),
      herramientaId: herramientaId == null && nullToAbsent
          ? const Value.absent()
          : Value(herramientaId),
    );
  }

  factory Gasto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Gasto(
      id: serializer.fromJson<int>(json['id']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      importe: serializer.fromJson<double>(json['importe']),
      categoria: $GastosTable.$convertercategoria.fromJson(
        serializer.fromJson<int>(json['categoria']),
      ),
      nota: serializer.fromJson<String?>(json['nota']),
      fotoTicketPath: serializer.fromJson<String?>(json['fotoTicketPath']),
      citaId: serializer.fromJson<int?>(json['citaId']),
      herramientaId: serializer.fromJson<int?>(json['herramientaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fecha': serializer.toJson<DateTime>(fecha),
      'importe': serializer.toJson<double>(importe),
      'categoria': serializer.toJson<int>(
        $GastosTable.$convertercategoria.toJson(categoria),
      ),
      'nota': serializer.toJson<String?>(nota),
      'fotoTicketPath': serializer.toJson<String?>(fotoTicketPath),
      'citaId': serializer.toJson<int?>(citaId),
      'herramientaId': serializer.toJson<int?>(herramientaId),
    };
  }

  Gasto copyWith({
    int? id,
    DateTime? fecha,
    double? importe,
    CategoriaGasto? categoria,
    Value<String?> nota = const Value.absent(),
    Value<String?> fotoTicketPath = const Value.absent(),
    Value<int?> citaId = const Value.absent(),
    Value<int?> herramientaId = const Value.absent(),
  }) => Gasto(
    id: id ?? this.id,
    fecha: fecha ?? this.fecha,
    importe: importe ?? this.importe,
    categoria: categoria ?? this.categoria,
    nota: nota.present ? nota.value : this.nota,
    fotoTicketPath: fotoTicketPath.present
        ? fotoTicketPath.value
        : this.fotoTicketPath,
    citaId: citaId.present ? citaId.value : this.citaId,
    herramientaId: herramientaId.present
        ? herramientaId.value
        : this.herramientaId,
  );
  Gasto copyWithCompanion(GastosCompanion data) {
    return Gasto(
      id: data.id.present ? data.id.value : this.id,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      importe: data.importe.present ? data.importe.value : this.importe,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      nota: data.nota.present ? data.nota.value : this.nota,
      fotoTicketPath: data.fotoTicketPath.present
          ? data.fotoTicketPath.value
          : this.fotoTicketPath,
      citaId: data.citaId.present ? data.citaId.value : this.citaId,
      herramientaId: data.herramientaId.present
          ? data.herramientaId.value
          : this.herramientaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Gasto(')
          ..write('id: $id, ')
          ..write('fecha: $fecha, ')
          ..write('importe: $importe, ')
          ..write('categoria: $categoria, ')
          ..write('nota: $nota, ')
          ..write('fotoTicketPath: $fotoTicketPath, ')
          ..write('citaId: $citaId, ')
          ..write('herramientaId: $herramientaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fecha,
    importe,
    categoria,
    nota,
    fotoTicketPath,
    citaId,
    herramientaId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Gasto &&
          other.id == this.id &&
          other.fecha == this.fecha &&
          other.importe == this.importe &&
          other.categoria == this.categoria &&
          other.nota == this.nota &&
          other.fotoTicketPath == this.fotoTicketPath &&
          other.citaId == this.citaId &&
          other.herramientaId == this.herramientaId);
}

class GastosCompanion extends UpdateCompanion<Gasto> {
  final Value<int> id;
  final Value<DateTime> fecha;
  final Value<double> importe;
  final Value<CategoriaGasto> categoria;
  final Value<String?> nota;
  final Value<String?> fotoTicketPath;
  final Value<int?> citaId;
  final Value<int?> herramientaId;
  const GastosCompanion({
    this.id = const Value.absent(),
    this.fecha = const Value.absent(),
    this.importe = const Value.absent(),
    this.categoria = const Value.absent(),
    this.nota = const Value.absent(),
    this.fotoTicketPath = const Value.absent(),
    this.citaId = const Value.absent(),
    this.herramientaId = const Value.absent(),
  });
  GastosCompanion.insert({
    this.id = const Value.absent(),
    required DateTime fecha,
    required double importe,
    required CategoriaGasto categoria,
    this.nota = const Value.absent(),
    this.fotoTicketPath = const Value.absent(),
    this.citaId = const Value.absent(),
    this.herramientaId = const Value.absent(),
  }) : fecha = Value(fecha),
       importe = Value(importe),
       categoria = Value(categoria);
  static Insertable<Gasto> custom({
    Expression<int>? id,
    Expression<DateTime>? fecha,
    Expression<double>? importe,
    Expression<int>? categoria,
    Expression<String>? nota,
    Expression<String>? fotoTicketPath,
    Expression<int>? citaId,
    Expression<int>? herramientaId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fecha != null) 'fecha': fecha,
      if (importe != null) 'importe': importe,
      if (categoria != null) 'categoria': categoria,
      if (nota != null) 'nota': nota,
      if (fotoTicketPath != null) 'foto_ticket_path': fotoTicketPath,
      if (citaId != null) 'cita_id': citaId,
      if (herramientaId != null) 'herramienta_id': herramientaId,
    });
  }

  GastosCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? fecha,
    Value<double>? importe,
    Value<CategoriaGasto>? categoria,
    Value<String?>? nota,
    Value<String?>? fotoTicketPath,
    Value<int?>? citaId,
    Value<int?>? herramientaId,
  }) {
    return GastosCompanion(
      id: id ?? this.id,
      fecha: fecha ?? this.fecha,
      importe: importe ?? this.importe,
      categoria: categoria ?? this.categoria,
      nota: nota ?? this.nota,
      fotoTicketPath: fotoTicketPath ?? this.fotoTicketPath,
      citaId: citaId ?? this.citaId,
      herramientaId: herramientaId ?? this.herramientaId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (importe.present) {
      map['importe'] = Variable<double>(importe.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<int>(
        $GastosTable.$convertercategoria.toSql(categoria.value),
      );
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (fotoTicketPath.present) {
      map['foto_ticket_path'] = Variable<String>(fotoTicketPath.value);
    }
    if (citaId.present) {
      map['cita_id'] = Variable<int>(citaId.value);
    }
    if (herramientaId.present) {
      map['herramienta_id'] = Variable<int>(herramientaId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GastosCompanion(')
          ..write('id: $id, ')
          ..write('fecha: $fecha, ')
          ..write('importe: $importe, ')
          ..write('categoria: $categoria, ')
          ..write('nota: $nota, ')
          ..write('fotoTicketPath: $fotoTicketPath, ')
          ..write('citaId: $citaId, ')
          ..write('herramientaId: $herramientaId')
          ..write(')'))
        .toString();
  }
}

class $CitaTareasTable extends CitaTareas
    with TableInfo<$CitaTareasTable, CitaTarea> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitaTareasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _citaIdMeta = const VerificationMeta('citaId');
  @override
  late final GeneratedColumn<int> citaId = GeneratedColumn<int>(
    'cita_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES citas (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tareaIdMeta = const VerificationMeta(
    'tareaId',
  );
  @override
  late final GeneratedColumn<int> tareaId = GeneratedColumn<int>(
    'tarea_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tareas_catalogo (id)',
    ),
  );
  static const VerificationMeta _nombreGuardadoMeta = const VerificationMeta(
    'nombreGuardado',
  );
  @override
  late final GeneratedColumn<String> nombreGuardado = GeneratedColumn<String>(
    'nombre_guardado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioGuardadoMeta = const VerificationMeta(
    'precioGuardado',
  );
  @override
  late final GeneratedColumn<double> precioGuardado = GeneratedColumn<double>(
    'precio_guardado',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    citaId,
    tareaId,
    nombreGuardado,
    precioGuardado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cita_tareas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CitaTarea> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cita_id')) {
      context.handle(
        _citaIdMeta,
        citaId.isAcceptableOrUnknown(data['cita_id']!, _citaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_citaIdMeta);
    }
    if (data.containsKey('tarea_id')) {
      context.handle(
        _tareaIdMeta,
        tareaId.isAcceptableOrUnknown(data['tarea_id']!, _tareaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tareaIdMeta);
    }
    if (data.containsKey('nombre_guardado')) {
      context.handle(
        _nombreGuardadoMeta,
        nombreGuardado.isAcceptableOrUnknown(
          data['nombre_guardado']!,
          _nombreGuardadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreGuardadoMeta);
    }
    if (data.containsKey('precio_guardado')) {
      context.handle(
        _precioGuardadoMeta,
        precioGuardado.isAcceptableOrUnknown(
          data['precio_guardado']!,
          _precioGuardadoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CitaTarea map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CitaTarea(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      citaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cita_id'],
      )!,
      tareaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarea_id'],
      )!,
      nombreGuardado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_guardado'],
      )!,
      precioGuardado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_guardado'],
      ),
    );
  }

  @override
  $CitaTareasTable createAlias(String alias) {
    return $CitaTareasTable(attachedDatabase, alias);
  }
}

class CitaTarea extends DataClass implements Insertable<CitaTarea> {
  final int id;
  final int citaId;
  final int tareaId;
  final String nombreGuardado;
  final double? precioGuardado;
  const CitaTarea({
    required this.id,
    required this.citaId,
    required this.tareaId,
    required this.nombreGuardado,
    this.precioGuardado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cita_id'] = Variable<int>(citaId);
    map['tarea_id'] = Variable<int>(tareaId);
    map['nombre_guardado'] = Variable<String>(nombreGuardado);
    if (!nullToAbsent || precioGuardado != null) {
      map['precio_guardado'] = Variable<double>(precioGuardado);
    }
    return map;
  }

  CitaTareasCompanion toCompanion(bool nullToAbsent) {
    return CitaTareasCompanion(
      id: Value(id),
      citaId: Value(citaId),
      tareaId: Value(tareaId),
      nombreGuardado: Value(nombreGuardado),
      precioGuardado: precioGuardado == null && nullToAbsent
          ? const Value.absent()
          : Value(precioGuardado),
    );
  }

  factory CitaTarea.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CitaTarea(
      id: serializer.fromJson<int>(json['id']),
      citaId: serializer.fromJson<int>(json['citaId']),
      tareaId: serializer.fromJson<int>(json['tareaId']),
      nombreGuardado: serializer.fromJson<String>(json['nombreGuardado']),
      precioGuardado: serializer.fromJson<double?>(json['precioGuardado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'citaId': serializer.toJson<int>(citaId),
      'tareaId': serializer.toJson<int>(tareaId),
      'nombreGuardado': serializer.toJson<String>(nombreGuardado),
      'precioGuardado': serializer.toJson<double?>(precioGuardado),
    };
  }

  CitaTarea copyWith({
    int? id,
    int? citaId,
    int? tareaId,
    String? nombreGuardado,
    Value<double?> precioGuardado = const Value.absent(),
  }) => CitaTarea(
    id: id ?? this.id,
    citaId: citaId ?? this.citaId,
    tareaId: tareaId ?? this.tareaId,
    nombreGuardado: nombreGuardado ?? this.nombreGuardado,
    precioGuardado: precioGuardado.present
        ? precioGuardado.value
        : this.precioGuardado,
  );
  CitaTarea copyWithCompanion(CitaTareasCompanion data) {
    return CitaTarea(
      id: data.id.present ? data.id.value : this.id,
      citaId: data.citaId.present ? data.citaId.value : this.citaId,
      tareaId: data.tareaId.present ? data.tareaId.value : this.tareaId,
      nombreGuardado: data.nombreGuardado.present
          ? data.nombreGuardado.value
          : this.nombreGuardado,
      precioGuardado: data.precioGuardado.present
          ? data.precioGuardado.value
          : this.precioGuardado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CitaTarea(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('tareaId: $tareaId, ')
          ..write('nombreGuardado: $nombreGuardado, ')
          ..write('precioGuardado: $precioGuardado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, citaId, tareaId, nombreGuardado, precioGuardado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CitaTarea &&
          other.id == this.id &&
          other.citaId == this.citaId &&
          other.tareaId == this.tareaId &&
          other.nombreGuardado == this.nombreGuardado &&
          other.precioGuardado == this.precioGuardado);
}

class CitaTareasCompanion extends UpdateCompanion<CitaTarea> {
  final Value<int> id;
  final Value<int> citaId;
  final Value<int> tareaId;
  final Value<String> nombreGuardado;
  final Value<double?> precioGuardado;
  const CitaTareasCompanion({
    this.id = const Value.absent(),
    this.citaId = const Value.absent(),
    this.tareaId = const Value.absent(),
    this.nombreGuardado = const Value.absent(),
    this.precioGuardado = const Value.absent(),
  });
  CitaTareasCompanion.insert({
    this.id = const Value.absent(),
    required int citaId,
    required int tareaId,
    required String nombreGuardado,
    this.precioGuardado = const Value.absent(),
  }) : citaId = Value(citaId),
       tareaId = Value(tareaId),
       nombreGuardado = Value(nombreGuardado);
  static Insertable<CitaTarea> custom({
    Expression<int>? id,
    Expression<int>? citaId,
    Expression<int>? tareaId,
    Expression<String>? nombreGuardado,
    Expression<double>? precioGuardado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (citaId != null) 'cita_id': citaId,
      if (tareaId != null) 'tarea_id': tareaId,
      if (nombreGuardado != null) 'nombre_guardado': nombreGuardado,
      if (precioGuardado != null) 'precio_guardado': precioGuardado,
    });
  }

  CitaTareasCompanion copyWith({
    Value<int>? id,
    Value<int>? citaId,
    Value<int>? tareaId,
    Value<String>? nombreGuardado,
    Value<double?>? precioGuardado,
  }) {
    return CitaTareasCompanion(
      id: id ?? this.id,
      citaId: citaId ?? this.citaId,
      tareaId: tareaId ?? this.tareaId,
      nombreGuardado: nombreGuardado ?? this.nombreGuardado,
      precioGuardado: precioGuardado ?? this.precioGuardado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (citaId.present) {
      map['cita_id'] = Variable<int>(citaId.value);
    }
    if (tareaId.present) {
      map['tarea_id'] = Variable<int>(tareaId.value);
    }
    if (nombreGuardado.present) {
      map['nombre_guardado'] = Variable<String>(nombreGuardado.value);
    }
    if (precioGuardado.present) {
      map['precio_guardado'] = Variable<double>(precioGuardado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitaTareasCompanion(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('tareaId: $tareaId, ')
          ..write('nombreGuardado: $nombreGuardado, ')
          ..write('precioGuardado: $precioGuardado')
          ..write(')'))
        .toString();
  }
}

class $CitaAyudantesTable extends CitaAyudantes
    with TableInfo<$CitaAyudantesTable, CitaAyudante> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitaAyudantesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _citaIdMeta = const VerificationMeta('citaId');
  @override
  late final GeneratedColumn<int> citaId = GeneratedColumn<int>(
    'cita_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES citas (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ayudanteIdMeta = const VerificationMeta(
    'ayudanteId',
  );
  @override
  late final GeneratedColumn<int> ayudanteId = GeneratedColumn<int>(
    'ayudante_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ayudantes (id)',
    ),
  );
  static const VerificationMeta _horasTrabajadasMeta = const VerificationMeta(
    'horasTrabajadas',
  );
  @override
  late final GeneratedColumn<double> horasTrabajadas = GeneratedColumn<double>(
    'horas_trabajadas',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costeAyudanteMeta = const VerificationMeta(
    'costeAyudante',
  );
  @override
  late final GeneratedColumn<double> costeAyudante = GeneratedColumn<double>(
    'coste_ayudante',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pagadoMeta = const VerificationMeta('pagado');
  @override
  late final GeneratedColumn<bool> pagado = GeneratedColumn<bool>(
    'pagado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pagado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    citaId,
    ayudanteId,
    horasTrabajadas,
    costeAyudante,
    pagado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cita_ayudantes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CitaAyudante> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cita_id')) {
      context.handle(
        _citaIdMeta,
        citaId.isAcceptableOrUnknown(data['cita_id']!, _citaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_citaIdMeta);
    }
    if (data.containsKey('ayudante_id')) {
      context.handle(
        _ayudanteIdMeta,
        ayudanteId.isAcceptableOrUnknown(data['ayudante_id']!, _ayudanteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ayudanteIdMeta);
    }
    if (data.containsKey('horas_trabajadas')) {
      context.handle(
        _horasTrabajadasMeta,
        horasTrabajadas.isAcceptableOrUnknown(
          data['horas_trabajadas']!,
          _horasTrabajadasMeta,
        ),
      );
    }
    if (data.containsKey('coste_ayudante')) {
      context.handle(
        _costeAyudanteMeta,
        costeAyudante.isAcceptableOrUnknown(
          data['coste_ayudante']!,
          _costeAyudanteMeta,
        ),
      );
    }
    if (data.containsKey('pagado')) {
      context.handle(
        _pagadoMeta,
        pagado.isAcceptableOrUnknown(data['pagado']!, _pagadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CitaAyudante map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CitaAyudante(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      citaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cita_id'],
      )!,
      ayudanteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayudante_id'],
      )!,
      horasTrabajadas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horas_trabajadas'],
      ),
      costeAyudante: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}coste_ayudante'],
      ),
      pagado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pagado'],
      )!,
    );
  }

  @override
  $CitaAyudantesTable createAlias(String alias) {
    return $CitaAyudantesTable(attachedDatabase, alias);
  }
}

class CitaAyudante extends DataClass implements Insertable<CitaAyudante> {
  final int id;
  final int citaId;
  final int ayudanteId;
  final double? horasTrabajadas;
  final double? costeAyudante;
  final bool pagado;
  const CitaAyudante({
    required this.id,
    required this.citaId,
    required this.ayudanteId,
    this.horasTrabajadas,
    this.costeAyudante,
    required this.pagado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cita_id'] = Variable<int>(citaId);
    map['ayudante_id'] = Variable<int>(ayudanteId);
    if (!nullToAbsent || horasTrabajadas != null) {
      map['horas_trabajadas'] = Variable<double>(horasTrabajadas);
    }
    if (!nullToAbsent || costeAyudante != null) {
      map['coste_ayudante'] = Variable<double>(costeAyudante);
    }
    map['pagado'] = Variable<bool>(pagado);
    return map;
  }

  CitaAyudantesCompanion toCompanion(bool nullToAbsent) {
    return CitaAyudantesCompanion(
      id: Value(id),
      citaId: Value(citaId),
      ayudanteId: Value(ayudanteId),
      horasTrabajadas: horasTrabajadas == null && nullToAbsent
          ? const Value.absent()
          : Value(horasTrabajadas),
      costeAyudante: costeAyudante == null && nullToAbsent
          ? const Value.absent()
          : Value(costeAyudante),
      pagado: Value(pagado),
    );
  }

  factory CitaAyudante.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CitaAyudante(
      id: serializer.fromJson<int>(json['id']),
      citaId: serializer.fromJson<int>(json['citaId']),
      ayudanteId: serializer.fromJson<int>(json['ayudanteId']),
      horasTrabajadas: serializer.fromJson<double?>(json['horasTrabajadas']),
      costeAyudante: serializer.fromJson<double?>(json['costeAyudante']),
      pagado: serializer.fromJson<bool>(json['pagado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'citaId': serializer.toJson<int>(citaId),
      'ayudanteId': serializer.toJson<int>(ayudanteId),
      'horasTrabajadas': serializer.toJson<double?>(horasTrabajadas),
      'costeAyudante': serializer.toJson<double?>(costeAyudante),
      'pagado': serializer.toJson<bool>(pagado),
    };
  }

  CitaAyudante copyWith({
    int? id,
    int? citaId,
    int? ayudanteId,
    Value<double?> horasTrabajadas = const Value.absent(),
    Value<double?> costeAyudante = const Value.absent(),
    bool? pagado,
  }) => CitaAyudante(
    id: id ?? this.id,
    citaId: citaId ?? this.citaId,
    ayudanteId: ayudanteId ?? this.ayudanteId,
    horasTrabajadas: horasTrabajadas.present
        ? horasTrabajadas.value
        : this.horasTrabajadas,
    costeAyudante: costeAyudante.present
        ? costeAyudante.value
        : this.costeAyudante,
    pagado: pagado ?? this.pagado,
  );
  CitaAyudante copyWithCompanion(CitaAyudantesCompanion data) {
    return CitaAyudante(
      id: data.id.present ? data.id.value : this.id,
      citaId: data.citaId.present ? data.citaId.value : this.citaId,
      ayudanteId: data.ayudanteId.present
          ? data.ayudanteId.value
          : this.ayudanteId,
      horasTrabajadas: data.horasTrabajadas.present
          ? data.horasTrabajadas.value
          : this.horasTrabajadas,
      costeAyudante: data.costeAyudante.present
          ? data.costeAyudante.value
          : this.costeAyudante,
      pagado: data.pagado.present ? data.pagado.value : this.pagado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CitaAyudante(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('ayudanteId: $ayudanteId, ')
          ..write('horasTrabajadas: $horasTrabajadas, ')
          ..write('costeAyudante: $costeAyudante, ')
          ..write('pagado: $pagado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    citaId,
    ayudanteId,
    horasTrabajadas,
    costeAyudante,
    pagado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CitaAyudante &&
          other.id == this.id &&
          other.citaId == this.citaId &&
          other.ayudanteId == this.ayudanteId &&
          other.horasTrabajadas == this.horasTrabajadas &&
          other.costeAyudante == this.costeAyudante &&
          other.pagado == this.pagado);
}

class CitaAyudantesCompanion extends UpdateCompanion<CitaAyudante> {
  final Value<int> id;
  final Value<int> citaId;
  final Value<int> ayudanteId;
  final Value<double?> horasTrabajadas;
  final Value<double?> costeAyudante;
  final Value<bool> pagado;
  const CitaAyudantesCompanion({
    this.id = const Value.absent(),
    this.citaId = const Value.absent(),
    this.ayudanteId = const Value.absent(),
    this.horasTrabajadas = const Value.absent(),
    this.costeAyudante = const Value.absent(),
    this.pagado = const Value.absent(),
  });
  CitaAyudantesCompanion.insert({
    this.id = const Value.absent(),
    required int citaId,
    required int ayudanteId,
    this.horasTrabajadas = const Value.absent(),
    this.costeAyudante = const Value.absent(),
    this.pagado = const Value.absent(),
  }) : citaId = Value(citaId),
       ayudanteId = Value(ayudanteId);
  static Insertable<CitaAyudante> custom({
    Expression<int>? id,
    Expression<int>? citaId,
    Expression<int>? ayudanteId,
    Expression<double>? horasTrabajadas,
    Expression<double>? costeAyudante,
    Expression<bool>? pagado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (citaId != null) 'cita_id': citaId,
      if (ayudanteId != null) 'ayudante_id': ayudanteId,
      if (horasTrabajadas != null) 'horas_trabajadas': horasTrabajadas,
      if (costeAyudante != null) 'coste_ayudante': costeAyudante,
      if (pagado != null) 'pagado': pagado,
    });
  }

  CitaAyudantesCompanion copyWith({
    Value<int>? id,
    Value<int>? citaId,
    Value<int>? ayudanteId,
    Value<double?>? horasTrabajadas,
    Value<double?>? costeAyudante,
    Value<bool>? pagado,
  }) {
    return CitaAyudantesCompanion(
      id: id ?? this.id,
      citaId: citaId ?? this.citaId,
      ayudanteId: ayudanteId ?? this.ayudanteId,
      horasTrabajadas: horasTrabajadas ?? this.horasTrabajadas,
      costeAyudante: costeAyudante ?? this.costeAyudante,
      pagado: pagado ?? this.pagado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (citaId.present) {
      map['cita_id'] = Variable<int>(citaId.value);
    }
    if (ayudanteId.present) {
      map['ayudante_id'] = Variable<int>(ayudanteId.value);
    }
    if (horasTrabajadas.present) {
      map['horas_trabajadas'] = Variable<double>(horasTrabajadas.value);
    }
    if (costeAyudante.present) {
      map['coste_ayudante'] = Variable<double>(costeAyudante.value);
    }
    if (pagado.present) {
      map['pagado'] = Variable<bool>(pagado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitaAyudantesCompanion(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('ayudanteId: $ayudanteId, ')
          ..write('horasTrabajadas: $horasTrabajadas, ')
          ..write('costeAyudante: $costeAyudante, ')
          ..write('pagado: $pagado')
          ..write(')'))
        .toString();
  }
}

class $CitaHerramientasTable extends CitaHerramientas
    with TableInfo<$CitaHerramientasTable, CitaHerramienta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitaHerramientasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _citaIdMeta = const VerificationMeta('citaId');
  @override
  late final GeneratedColumn<int> citaId = GeneratedColumn<int>(
    'cita_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES citas (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _herramientaIdMeta = const VerificationMeta(
    'herramientaId',
  );
  @override
  late final GeneratedColumn<int> herramientaId = GeneratedColumn<int>(
    'herramienta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES herramientas (id)',
    ),
  );
  static const VerificationMeta _horasUsoMeta = const VerificationMeta(
    'horasUso',
  );
  @override
  late final GeneratedColumn<double> horasUso = GeneratedColumn<double>(
    'horas_uso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, citaId, herramientaId, horasUso];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cita_herramientas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CitaHerramienta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cita_id')) {
      context.handle(
        _citaIdMeta,
        citaId.isAcceptableOrUnknown(data['cita_id']!, _citaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_citaIdMeta);
    }
    if (data.containsKey('herramienta_id')) {
      context.handle(
        _herramientaIdMeta,
        herramientaId.isAcceptableOrUnknown(
          data['herramienta_id']!,
          _herramientaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_herramientaIdMeta);
    }
    if (data.containsKey('horas_uso')) {
      context.handle(
        _horasUsoMeta,
        horasUso.isAcceptableOrUnknown(data['horas_uso']!, _horasUsoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CitaHerramienta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CitaHerramienta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      citaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cita_id'],
      )!,
      herramientaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}herramienta_id'],
      )!,
      horasUso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horas_uso'],
      ),
    );
  }

  @override
  $CitaHerramientasTable createAlias(String alias) {
    return $CitaHerramientasTable(attachedDatabase, alias);
  }
}

class CitaHerramienta extends DataClass implements Insertable<CitaHerramienta> {
  final int id;
  final int citaId;
  final int herramientaId;
  final double? horasUso;
  const CitaHerramienta({
    required this.id,
    required this.citaId,
    required this.herramientaId,
    this.horasUso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cita_id'] = Variable<int>(citaId);
    map['herramienta_id'] = Variable<int>(herramientaId);
    if (!nullToAbsent || horasUso != null) {
      map['horas_uso'] = Variable<double>(horasUso);
    }
    return map;
  }

  CitaHerramientasCompanion toCompanion(bool nullToAbsent) {
    return CitaHerramientasCompanion(
      id: Value(id),
      citaId: Value(citaId),
      herramientaId: Value(herramientaId),
      horasUso: horasUso == null && nullToAbsent
          ? const Value.absent()
          : Value(horasUso),
    );
  }

  factory CitaHerramienta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CitaHerramienta(
      id: serializer.fromJson<int>(json['id']),
      citaId: serializer.fromJson<int>(json['citaId']),
      herramientaId: serializer.fromJson<int>(json['herramientaId']),
      horasUso: serializer.fromJson<double?>(json['horasUso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'citaId': serializer.toJson<int>(citaId),
      'herramientaId': serializer.toJson<int>(herramientaId),
      'horasUso': serializer.toJson<double?>(horasUso),
    };
  }

  CitaHerramienta copyWith({
    int? id,
    int? citaId,
    int? herramientaId,
    Value<double?> horasUso = const Value.absent(),
  }) => CitaHerramienta(
    id: id ?? this.id,
    citaId: citaId ?? this.citaId,
    herramientaId: herramientaId ?? this.herramientaId,
    horasUso: horasUso.present ? horasUso.value : this.horasUso,
  );
  CitaHerramienta copyWithCompanion(CitaHerramientasCompanion data) {
    return CitaHerramienta(
      id: data.id.present ? data.id.value : this.id,
      citaId: data.citaId.present ? data.citaId.value : this.citaId,
      herramientaId: data.herramientaId.present
          ? data.herramientaId.value
          : this.herramientaId,
      horasUso: data.horasUso.present ? data.horasUso.value : this.horasUso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CitaHerramienta(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('herramientaId: $herramientaId, ')
          ..write('horasUso: $horasUso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, citaId, herramientaId, horasUso);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CitaHerramienta &&
          other.id == this.id &&
          other.citaId == this.citaId &&
          other.herramientaId == this.herramientaId &&
          other.horasUso == this.horasUso);
}

class CitaHerramientasCompanion extends UpdateCompanion<CitaHerramienta> {
  final Value<int> id;
  final Value<int> citaId;
  final Value<int> herramientaId;
  final Value<double?> horasUso;
  const CitaHerramientasCompanion({
    this.id = const Value.absent(),
    this.citaId = const Value.absent(),
    this.herramientaId = const Value.absent(),
    this.horasUso = const Value.absent(),
  });
  CitaHerramientasCompanion.insert({
    this.id = const Value.absent(),
    required int citaId,
    required int herramientaId,
    this.horasUso = const Value.absent(),
  }) : citaId = Value(citaId),
       herramientaId = Value(herramientaId);
  static Insertable<CitaHerramienta> custom({
    Expression<int>? id,
    Expression<int>? citaId,
    Expression<int>? herramientaId,
    Expression<double>? horasUso,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (citaId != null) 'cita_id': citaId,
      if (herramientaId != null) 'herramienta_id': herramientaId,
      if (horasUso != null) 'horas_uso': horasUso,
    });
  }

  CitaHerramientasCompanion copyWith({
    Value<int>? id,
    Value<int>? citaId,
    Value<int>? herramientaId,
    Value<double?>? horasUso,
  }) {
    return CitaHerramientasCompanion(
      id: id ?? this.id,
      citaId: citaId ?? this.citaId,
      herramientaId: herramientaId ?? this.herramientaId,
      horasUso: horasUso ?? this.horasUso,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (citaId.present) {
      map['cita_id'] = Variable<int>(citaId.value);
    }
    if (herramientaId.present) {
      map['herramienta_id'] = Variable<int>(herramientaId.value);
    }
    if (horasUso.present) {
      map['horas_uso'] = Variable<double>(horasUso.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitaHerramientasCompanion(')
          ..write('id: $id, ')
          ..write('citaId: $citaId, ')
          ..write('herramientaId: $herramientaId, ')
          ..write('horasUso: $horasUso')
          ..write(')'))
        .toString();
  }
}

class $ClienteTareasRutinariasTable extends ClienteTareasRutinarias
    with TableInfo<$ClienteTareasRutinariasTable, ClienteTareasRutinaria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClienteTareasRutinariasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id)',
    ),
  );
  static const VerificationMeta _tareaIdMeta = const VerificationMeta(
    'tareaId',
  );
  @override
  late final GeneratedColumn<int> tareaId = GeneratedColumn<int>(
    'tarea_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tareas_catalogo (id)',
    ),
  );
  static const VerificationMeta _frecuenciaDiasMeta = const VerificationMeta(
    'frecuenciaDias',
  );
  @override
  late final GeneratedColumn<int> frecuenciaDias = GeneratedColumn<int>(
    'frecuencia_dias',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracionMinMeta = const VerificationMeta(
    'duracionMin',
  );
  @override
  late final GeneratedColumn<int> duracionMin = GeneratedColumn<int>(
    'duracion_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _precioAcordadoMeta = const VerificationMeta(
    'precioAcordado',
  );
  @override
  late final GeneratedColumn<double> precioAcordado = GeneratedColumn<double>(
    'precio_acordado',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clienteId,
    tareaId,
    frecuenciaDias,
    duracionMin,
    precioAcordado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cliente_tareas_rutinarias';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClienteTareasRutinaria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('tarea_id')) {
      context.handle(
        _tareaIdMeta,
        tareaId.isAcceptableOrUnknown(data['tarea_id']!, _tareaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tareaIdMeta);
    }
    if (data.containsKey('frecuencia_dias')) {
      context.handle(
        _frecuenciaDiasMeta,
        frecuenciaDias.isAcceptableOrUnknown(
          data['frecuencia_dias']!,
          _frecuenciaDiasMeta,
        ),
      );
    }
    if (data.containsKey('duracion_min')) {
      context.handle(
        _duracionMinMeta,
        duracionMin.isAcceptableOrUnknown(
          data['duracion_min']!,
          _duracionMinMeta,
        ),
      );
    }
    if (data.containsKey('precio_acordado')) {
      context.handle(
        _precioAcordadoMeta,
        precioAcordado.isAcceptableOrUnknown(
          data['precio_acordado']!,
          _precioAcordadoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClienteTareasRutinaria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClienteTareasRutinaria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      tareaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarea_id'],
      )!,
      frecuenciaDias: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frecuencia_dias'],
      ),
      duracionMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracion_min'],
      ),
      precioAcordado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_acordado'],
      ),
    );
  }

  @override
  $ClienteTareasRutinariasTable createAlias(String alias) {
    return $ClienteTareasRutinariasTable(attachedDatabase, alias);
  }
}

class ClienteTareasRutinaria extends DataClass
    implements Insertable<ClienteTareasRutinaria> {
  final int id;
  final int clienteId;
  final int tareaId;
  final int? frecuenciaDias;
  final int? duracionMin;
  final double? precioAcordado;
  const ClienteTareasRutinaria({
    required this.id,
    required this.clienteId,
    required this.tareaId,
    this.frecuenciaDias,
    this.duracionMin,
    this.precioAcordado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<int>(clienteId);
    map['tarea_id'] = Variable<int>(tareaId);
    if (!nullToAbsent || frecuenciaDias != null) {
      map['frecuencia_dias'] = Variable<int>(frecuenciaDias);
    }
    if (!nullToAbsent || duracionMin != null) {
      map['duracion_min'] = Variable<int>(duracionMin);
    }
    if (!nullToAbsent || precioAcordado != null) {
      map['precio_acordado'] = Variable<double>(precioAcordado);
    }
    return map;
  }

  ClienteTareasRutinariasCompanion toCompanion(bool nullToAbsent) {
    return ClienteTareasRutinariasCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      tareaId: Value(tareaId),
      frecuenciaDias: frecuenciaDias == null && nullToAbsent
          ? const Value.absent()
          : Value(frecuenciaDias),
      duracionMin: duracionMin == null && nullToAbsent
          ? const Value.absent()
          : Value(duracionMin),
      precioAcordado: precioAcordado == null && nullToAbsent
          ? const Value.absent()
          : Value(precioAcordado),
    );
  }

  factory ClienteTareasRutinaria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClienteTareasRutinaria(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      tareaId: serializer.fromJson<int>(json['tareaId']),
      frecuenciaDias: serializer.fromJson<int?>(json['frecuenciaDias']),
      duracionMin: serializer.fromJson<int?>(json['duracionMin']),
      precioAcordado: serializer.fromJson<double?>(json['precioAcordado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<int>(clienteId),
      'tareaId': serializer.toJson<int>(tareaId),
      'frecuenciaDias': serializer.toJson<int?>(frecuenciaDias),
      'duracionMin': serializer.toJson<int?>(duracionMin),
      'precioAcordado': serializer.toJson<double?>(precioAcordado),
    };
  }

  ClienteTareasRutinaria copyWith({
    int? id,
    int? clienteId,
    int? tareaId,
    Value<int?> frecuenciaDias = const Value.absent(),
    Value<int?> duracionMin = const Value.absent(),
    Value<double?> precioAcordado = const Value.absent(),
  }) => ClienteTareasRutinaria(
    id: id ?? this.id,
    clienteId: clienteId ?? this.clienteId,
    tareaId: tareaId ?? this.tareaId,
    frecuenciaDias: frecuenciaDias.present
        ? frecuenciaDias.value
        : this.frecuenciaDias,
    duracionMin: duracionMin.present ? duracionMin.value : this.duracionMin,
    precioAcordado: precioAcordado.present
        ? precioAcordado.value
        : this.precioAcordado,
  );
  ClienteTareasRutinaria copyWithCompanion(
    ClienteTareasRutinariasCompanion data,
  ) {
    return ClienteTareasRutinaria(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      tareaId: data.tareaId.present ? data.tareaId.value : this.tareaId,
      frecuenciaDias: data.frecuenciaDias.present
          ? data.frecuenciaDias.value
          : this.frecuenciaDias,
      duracionMin: data.duracionMin.present
          ? data.duracionMin.value
          : this.duracionMin,
      precioAcordado: data.precioAcordado.present
          ? data.precioAcordado.value
          : this.precioAcordado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClienteTareasRutinaria(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('tareaId: $tareaId, ')
          ..write('frecuenciaDias: $frecuenciaDias, ')
          ..write('duracionMin: $duracionMin, ')
          ..write('precioAcordado: $precioAcordado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clienteId,
    tareaId,
    frecuenciaDias,
    duracionMin,
    precioAcordado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClienteTareasRutinaria &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.tareaId == this.tareaId &&
          other.frecuenciaDias == this.frecuenciaDias &&
          other.duracionMin == this.duracionMin &&
          other.precioAcordado == this.precioAcordado);
}

class ClienteTareasRutinariasCompanion
    extends UpdateCompanion<ClienteTareasRutinaria> {
  final Value<int> id;
  final Value<int> clienteId;
  final Value<int> tareaId;
  final Value<int?> frecuenciaDias;
  final Value<int?> duracionMin;
  final Value<double?> precioAcordado;
  const ClienteTareasRutinariasCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.tareaId = const Value.absent(),
    this.frecuenciaDias = const Value.absent(),
    this.duracionMin = const Value.absent(),
    this.precioAcordado = const Value.absent(),
  });
  ClienteTareasRutinariasCompanion.insert({
    this.id = const Value.absent(),
    required int clienteId,
    required int tareaId,
    this.frecuenciaDias = const Value.absent(),
    this.duracionMin = const Value.absent(),
    this.precioAcordado = const Value.absent(),
  }) : clienteId = Value(clienteId),
       tareaId = Value(tareaId);
  static Insertable<ClienteTareasRutinaria> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<int>? tareaId,
    Expression<int>? frecuenciaDias,
    Expression<int>? duracionMin,
    Expression<double>? precioAcordado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (tareaId != null) 'tarea_id': tareaId,
      if (frecuenciaDias != null) 'frecuencia_dias': frecuenciaDias,
      if (duracionMin != null) 'duracion_min': duracionMin,
      if (precioAcordado != null) 'precio_acordado': precioAcordado,
    });
  }

  ClienteTareasRutinariasCompanion copyWith({
    Value<int>? id,
    Value<int>? clienteId,
    Value<int>? tareaId,
    Value<int?>? frecuenciaDias,
    Value<int?>? duracionMin,
    Value<double?>? precioAcordado,
  }) {
    return ClienteTareasRutinariasCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      tareaId: tareaId ?? this.tareaId,
      frecuenciaDias: frecuenciaDias ?? this.frecuenciaDias,
      duracionMin: duracionMin ?? this.duracionMin,
      precioAcordado: precioAcordado ?? this.precioAcordado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (tareaId.present) {
      map['tarea_id'] = Variable<int>(tareaId.value);
    }
    if (frecuenciaDias.present) {
      map['frecuencia_dias'] = Variable<int>(frecuenciaDias.value);
    }
    if (duracionMin.present) {
      map['duracion_min'] = Variable<int>(duracionMin.value);
    }
    if (precioAcordado.present) {
      map['precio_acordado'] = Variable<double>(precioAcordado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClienteTareasRutinariasCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('tareaId: $tareaId, ')
          ..write('frecuenciaDias: $frecuenciaDias, ')
          ..write('duracionMin: $duracionMin, ')
          ..write('precioAcordado: $precioAcordado')
          ..write(')'))
        .toString();
  }
}

class $TareaHerramientasTable extends TareaHerramientas
    with TableInfo<$TareaHerramientasTable, TareaHerramienta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TareaHerramientasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tareaIdMeta = const VerificationMeta(
    'tareaId',
  );
  @override
  late final GeneratedColumn<int> tareaId = GeneratedColumn<int>(
    'tarea_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tareas_catalogo (id)',
    ),
  );
  static const VerificationMeta _herramientaIdMeta = const VerificationMeta(
    'herramientaId',
  );
  @override
  late final GeneratedColumn<int> herramientaId = GeneratedColumn<int>(
    'herramienta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES herramientas (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [tareaId, herramientaId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tarea_herramientas';
  @override
  VerificationContext validateIntegrity(
    Insertable<TareaHerramienta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tarea_id')) {
      context.handle(
        _tareaIdMeta,
        tareaId.isAcceptableOrUnknown(data['tarea_id']!, _tareaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tareaIdMeta);
    }
    if (data.containsKey('herramienta_id')) {
      context.handle(
        _herramientaIdMeta,
        herramientaId.isAcceptableOrUnknown(
          data['herramienta_id']!,
          _herramientaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_herramientaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tareaId, herramientaId};
  @override
  TareaHerramienta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TareaHerramienta(
      tareaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarea_id'],
      )!,
      herramientaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}herramienta_id'],
      )!,
    );
  }

  @override
  $TareaHerramientasTable createAlias(String alias) {
    return $TareaHerramientasTable(attachedDatabase, alias);
  }
}

class TareaHerramienta extends DataClass
    implements Insertable<TareaHerramienta> {
  final int tareaId;
  final int herramientaId;
  const TareaHerramienta({required this.tareaId, required this.herramientaId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tarea_id'] = Variable<int>(tareaId);
    map['herramienta_id'] = Variable<int>(herramientaId);
    return map;
  }

  TareaHerramientasCompanion toCompanion(bool nullToAbsent) {
    return TareaHerramientasCompanion(
      tareaId: Value(tareaId),
      herramientaId: Value(herramientaId),
    );
  }

  factory TareaHerramienta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TareaHerramienta(
      tareaId: serializer.fromJson<int>(json['tareaId']),
      herramientaId: serializer.fromJson<int>(json['herramientaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tareaId': serializer.toJson<int>(tareaId),
      'herramientaId': serializer.toJson<int>(herramientaId),
    };
  }

  TareaHerramienta copyWith({int? tareaId, int? herramientaId}) =>
      TareaHerramienta(
        tareaId: tareaId ?? this.tareaId,
        herramientaId: herramientaId ?? this.herramientaId,
      );
  TareaHerramienta copyWithCompanion(TareaHerramientasCompanion data) {
    return TareaHerramienta(
      tareaId: data.tareaId.present ? data.tareaId.value : this.tareaId,
      herramientaId: data.herramientaId.present
          ? data.herramientaId.value
          : this.herramientaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TareaHerramienta(')
          ..write('tareaId: $tareaId, ')
          ..write('herramientaId: $herramientaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tareaId, herramientaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TareaHerramienta &&
          other.tareaId == this.tareaId &&
          other.herramientaId == this.herramientaId);
}

class TareaHerramientasCompanion extends UpdateCompanion<TareaHerramienta> {
  final Value<int> tareaId;
  final Value<int> herramientaId;
  final Value<int> rowid;
  const TareaHerramientasCompanion({
    this.tareaId = const Value.absent(),
    this.herramientaId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TareaHerramientasCompanion.insert({
    required int tareaId,
    required int herramientaId,
    this.rowid = const Value.absent(),
  }) : tareaId = Value(tareaId),
       herramientaId = Value(herramientaId);
  static Insertable<TareaHerramienta> custom({
    Expression<int>? tareaId,
    Expression<int>? herramientaId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tareaId != null) 'tarea_id': tareaId,
      if (herramientaId != null) 'herramienta_id': herramientaId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TareaHerramientasCompanion copyWith({
    Value<int>? tareaId,
    Value<int>? herramientaId,
    Value<int>? rowid,
  }) {
    return TareaHerramientasCompanion(
      tareaId: tareaId ?? this.tareaId,
      herramientaId: herramientaId ?? this.herramientaId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tareaId.present) {
      map['tarea_id'] = Variable<int>(tareaId.value);
    }
    if (herramientaId.present) {
      map['herramienta_id'] = Variable<int>(herramientaId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TareaHerramientasCompanion(')
          ..write('tareaId: $tareaId, ')
          ..write('herramientaId: $herramientaId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientesTable clientes = $ClientesTable(this);
  late final $TareasCatalogoTable tareasCatalogo = $TareasCatalogoTable(this);
  late final $HerramientasTable herramientas = $HerramientasTable(this);
  late final $AyudantesTable ayudantes = $AyudantesTable(this);
  late final $CitasTable citas = $CitasTable(this);
  late final $GastosTable gastos = $GastosTable(this);
  late final $CitaTareasTable citaTareas = $CitaTareasTable(this);
  late final $CitaAyudantesTable citaAyudantes = $CitaAyudantesTable(this);
  late final $CitaHerramientasTable citaHerramientas = $CitaHerramientasTable(
    this,
  );
  late final $ClienteTareasRutinariasTable clienteTareasRutinarias =
      $ClienteTareasRutinariasTable(this);
  late final $TareaHerramientasTable tareaHerramientas =
      $TareaHerramientasTable(this);
  late final Index idxCitasFechaInicio = Index(
    'idx_citas_fecha_inicio',
    'CREATE INDEX idx_citas_fecha_inicio ON citas (fecha_inicio)',
  );
  late final Index idxGastosFecha = Index(
    'idx_gastos_fecha',
    'CREATE INDEX idx_gastos_fecha ON gastos (fecha)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clientes,
    tareasCatalogo,
    herramientas,
    ayudantes,
    citas,
    gastos,
    citaTareas,
    citaAyudantes,
    citaHerramientas,
    clienteTareasRutinarias,
    tareaHerramientas,
    idxCitasFechaInicio,
    idxGastosFecha,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'citas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('gastos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'herramientas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('gastos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'citas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cita_tareas', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'citas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cita_ayudantes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'citas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cita_herramientas', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ClientesTableCreateCompanionBuilder = ClientesCompanion Function({
  Value<int> id,
  required String nombre,
  Value<String?> telefono,
  Value<String?> direccion,
  Value<double?> latitud,
  Value<double?> longitud,
  Value<String?> fotoCasaPath,
  Value<String?> notas,
  Value<bool> activo,
});
typedef $$ClientesTableUpdateCompanionBuilder = ClientesCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<String?> telefono,
  Value<String?> direccion,
  Value<double?> latitud,
  Value<double?> longitud,
  Value<String?> fotoCasaPath,
  Value<String?> notas,
  Value<bool> activo,
});

final class $$ClientesTableReferences
    extends BaseReferences<_$AppDatabase, $ClientesTable, Cliente> {
  $$ClientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CitasTable, List<Cita>> _citasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.citas,
    aliasName: 'clientes__id__citas__cliente_id',
  );

  $$CitasTableProcessedTableManager get citasRefs {
    final manager = $$CitasTableTableManager(
      $_db,
      $_db.citas,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_citasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ClienteTareasRutinariasTable,
    List<ClienteTareasRutinaria>
  >
  _clienteTareasRutinariasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.clienteTareasRutinarias,
        aliasName: 'clientes__id__cliente_tareas_rutinarias__cliente_id',
      );

  $$ClienteTareasRutinariasTableProcessedTableManager
  get clienteTareasRutinariasRefs {
    final manager = $$ClienteTareasRutinariasTableTableManager(
      $_db,
      $_db.clienteTareasRutinarias,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clienteTareasRutinariasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientesTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoCasaPath => $composableBuilder(
    column: $table.fotoCasaPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> citasRefs(
    Expression<bool> Function($$CitasTableFilterComposer f) f,
  ) {
    final $$CitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableFilterComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> clienteTareasRutinariasRefs(
    Expression<bool> Function($$ClienteTareasRutinariasTableFilterComposer f) f,
  ) {
    final $$ClienteTareasRutinariasTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clienteTareasRutinarias,
          getReferencedColumn: (t) => t.clienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClienteTareasRutinariasTableFilterComposer(
                $db: $db,
                $table: $db.clienteTareasRutinarias,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoCasaPath => $composableBuilder(
    column: $table.fotoCasaPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<String> get direccion =>
      $composableBuilder(column: $table.direccion, builder: (column) => column);

  GeneratedColumn<double> get latitud =>
      $composableBuilder(column: $table.latitud, builder: (column) => column);

  GeneratedColumn<double> get longitud =>
      $composableBuilder(column: $table.longitud, builder: (column) => column);

  GeneratedColumn<String> get fotoCasaPath => $composableBuilder(
    column: $table.fotoCasaPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> citasRefs<T extends Object>(
    Expression<T> Function($$CitasTableAnnotationComposer a) f,
  ) {
    final $$CitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableAnnotationComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> clienteTareasRutinariasRefs<T extends Object>(
    Expression<T> Function($$ClienteTareasRutinariasTableAnnotationComposer a)
    f,
  ) {
    final $$ClienteTareasRutinariasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clienteTareasRutinarias,
          getReferencedColumn: (t) => t.clienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClienteTareasRutinariasTableAnnotationComposer(
                $db: $db,
                $table: $db.clienteTareasRutinarias,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientesTable,
          Cliente,
          $$ClientesTableFilterComposer,
          $$ClientesTableOrderingComposer,
          $$ClientesTableAnnotationComposer,
          $$ClientesTableCreateCompanionBuilder,
          $$ClientesTableUpdateCompanionBuilder,
          (Cliente, $$ClientesTableReferences),
          Cliente,
          PrefetchHooks Function({
            bool citasRefs,
            bool clienteTareasRutinariasRefs,
          })
        > {
  $$ClientesTableTableManager(_$AppDatabase db, $ClientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> direccion = const Value.absent(),
                Value<double?> latitud = const Value.absent(),
                Value<double?> longitud = const Value.absent(),
                Value<String?> fotoCasaPath = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => ClientesCompanion(
                id: id,
                nombre: nombre,
                telefono: telefono,
                direccion: direccion,
                latitud: latitud,
                longitud: longitud,
                fotoCasaPath: fotoCasaPath,
                notas: notas,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<String?> telefono = const Value.absent(),
                Value<String?> direccion = const Value.absent(),
                Value<double?> latitud = const Value.absent(),
                Value<double?> longitud = const Value.absent(),
                Value<String?> fotoCasaPath = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => ClientesCompanion.insert(
                id: id,
                nombre: nombre,
                telefono: telefono,
                direccion: direccion,
                latitud: latitud,
                longitud: longitud,
                fotoCasaPath: fotoCasaPath,
                notas: notas,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClientesTable, Cliente>(table),
                  $$ClientesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({citasRefs = false, clienteTareasRutinariasRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (citasRefs) db.citas,
                    if (clienteTareasRutinariasRefs) db.clienteTareasRutinarias,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (citasRefs)
                        await $_getPrefetchedDataByColumns<
                          Cliente,
                          $ClientesTable,
                          Cita,
                          $CitasTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableReferences
                              ._citasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableReferences(
                                db,
                                table,
                                p0,
                              ).citasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cliente_id',
                          typedResults: items,
                        ),
                      if (clienteTareasRutinariasRefs)
                        await $_getPrefetchedDataByColumns<
                          Cliente,
                          $ClientesTable,
                          ClienteTareasRutinaria,
                          $ClienteTareasRutinariasTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableReferences
                              ._clienteTareasRutinariasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableReferences(
                                db,
                                table,
                                p0,
                              ).clienteTareasRutinariasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cliente_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientesTable,
      Cliente,
      $$ClientesTableFilterComposer,
      $$ClientesTableOrderingComposer,
      $$ClientesTableAnnotationComposer,
      $$ClientesTableCreateCompanionBuilder,
      $$ClientesTableUpdateCompanionBuilder,
      (Cliente, $$ClientesTableReferences),
      Cliente,
      PrefetchHooks Function({bool citasRefs, bool clienteTareasRutinariasRefs})
    >;
typedef $$TareasCatalogoTableCreateCompanionBuilder =
    TareasCatalogoCompanion Function({
      Value<int> id,
      required String nombre,
      Value<String> icono,
      Value<int> color,
      Value<TipoCobro> tipoCobro,
      Value<double?> tarifaDefecto,
      Value<int> duracionMin,
      Value<bool> llevarRestos,
      Value<double?> precioRestos,
      Value<double?> precioTotalDefecto,
      Value<bool> activo,
    });
typedef $$TareasCatalogoTableUpdateCompanionBuilder =
    TareasCatalogoCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String> icono,
      Value<int> color,
      Value<TipoCobro> tipoCobro,
      Value<double?> tarifaDefecto,
      Value<int> duracionMin,
      Value<bool> llevarRestos,
      Value<double?> precioRestos,
      Value<double?> precioTotalDefecto,
      Value<bool> activo,
    });

final class $$TareasCatalogoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TareasCatalogoTable,
          TareasCatalogoData
        > {
  $$TareasCatalogoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CitaTareasTable, List<CitaTarea>>
  _citaTareasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaTareas,
    aliasName: 'tareas_catalogo__id__cita_tareas__tarea_id',
  );

  $$CitaTareasTableProcessedTableManager get citaTareasRefs {
    final manager = $$CitaTareasTableTableManager(
      $_db,
      $_db.citaTareas,
    ).filter((f) => f.tareaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_citaTareasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ClienteTareasRutinariasTable,
    List<ClienteTareasRutinaria>
  >
  _clienteTareasRutinariasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.clienteTareasRutinarias,
        aliasName: 'tareas_catalogo__id__cliente_tareas_rutinarias__tarea_id',
      );

  $$ClienteTareasRutinariasTableProcessedTableManager
  get clienteTareasRutinariasRefs {
    final manager = $$ClienteTareasRutinariasTableTableManager(
      $_db,
      $_db.clienteTareasRutinarias,
    ).filter((f) => f.tareaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clienteTareasRutinariasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TareaHerramientasTable, List<TareaHerramienta>>
  _tareaHerramientasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.tareaHerramientas,
        aliasName: 'tareas_catalogo__id__tarea_herramientas__tarea_id',
      );

  $$TareaHerramientasTableProcessedTableManager get tareaHerramientasRefs {
    final manager = $$TareaHerramientasTableTableManager(
      $_db,
      $_db.tareaHerramientas,
    ).filter((f) => f.tareaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tareaHerramientasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TareasCatalogoTableFilterComposer
    extends Composer<_$AppDatabase, $TareasCatalogoTable> {
  $$TareasCatalogoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoCobro, TipoCobro, int> get tipoCobro =>
      $composableBuilder(
        column: $table.tipoCobro,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get tarifaDefecto => $composableBuilder(
    column: $table.tarifaDefecto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioTotalDefecto => $composableBuilder(
    column: $table.precioTotalDefecto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> citaTareasRefs(
    Expression<bool> Function($$CitaTareasTableFilterComposer f) f,
  ) {
    final $$CitaTareasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaTareas,
      getReferencedColumn: (t) => t.tareaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaTareasTableFilterComposer(
            $db: $db,
            $table: $db.citaTareas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> clienteTareasRutinariasRefs(
    Expression<bool> Function($$ClienteTareasRutinariasTableFilterComposer f) f,
  ) {
    final $$ClienteTareasRutinariasTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clienteTareasRutinarias,
          getReferencedColumn: (t) => t.tareaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClienteTareasRutinariasTableFilterComposer(
                $db: $db,
                $table: $db.clienteTareasRutinarias,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> tareaHerramientasRefs(
    Expression<bool> Function($$TareaHerramientasTableFilterComposer f) f,
  ) {
    final $$TareaHerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tareaHerramientas,
      getReferencedColumn: (t) => t.tareaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareaHerramientasTableFilterComposer(
            $db: $db,
            $table: $db.tareaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TareasCatalogoTableOrderingComposer
    extends Composer<_$AppDatabase, $TareasCatalogoTable> {
  $$TareasCatalogoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipoCobro => $composableBuilder(
    column: $table.tipoCobro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tarifaDefecto => $composableBuilder(
    column: $table.tarifaDefecto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioTotalDefecto => $composableBuilder(
    column: $table.precioTotalDefecto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TareasCatalogoTableAnnotationComposer
    extends Composer<_$AppDatabase, $TareasCatalogoTable> {
  $$TareasCatalogoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCobro, int> get tipoCobro =>
      $composableBuilder(column: $table.tipoCobro, builder: (column) => column);

  GeneratedColumn<double> get tarifaDefecto => $composableBuilder(
    column: $table.tarifaDefecto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioTotalDefecto => $composableBuilder(
    column: $table.precioTotalDefecto,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> citaTareasRefs<T extends Object>(
    Expression<T> Function($$CitaTareasTableAnnotationComposer a) f,
  ) {
    final $$CitaTareasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaTareas,
      getReferencedColumn: (t) => t.tareaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaTareasTableAnnotationComposer(
            $db: $db,
            $table: $db.citaTareas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> clienteTareasRutinariasRefs<T extends Object>(
    Expression<T> Function($$ClienteTareasRutinariasTableAnnotationComposer a)
    f,
  ) {
    final $$ClienteTareasRutinariasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clienteTareasRutinarias,
          getReferencedColumn: (t) => t.tareaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClienteTareasRutinariasTableAnnotationComposer(
                $db: $db,
                $table: $db.clienteTareasRutinarias,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tareaHerramientasRefs<T extends Object>(
    Expression<T> Function($$TareaHerramientasTableAnnotationComposer a) f,
  ) {
    final $$TareaHerramientasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.tareaHerramientas,
          getReferencedColumn: (t) => t.tareaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TareaHerramientasTableAnnotationComposer(
                $db: $db,
                $table: $db.tareaHerramientas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TareasCatalogoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TareasCatalogoTable,
          TareasCatalogoData,
          $$TareasCatalogoTableFilterComposer,
          $$TareasCatalogoTableOrderingComposer,
          $$TareasCatalogoTableAnnotationComposer,
          $$TareasCatalogoTableCreateCompanionBuilder,
          $$TareasCatalogoTableUpdateCompanionBuilder,
          (TareasCatalogoData, $$TareasCatalogoTableReferences),
          TareasCatalogoData,
          PrefetchHooks Function({
            bool citaTareasRefs,
            bool clienteTareasRutinariasRefs,
            bool tareaHerramientasRefs,
          })
        > {
  $$TareasCatalogoTableTableManager(
    _$AppDatabase db,
    $TareasCatalogoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TareasCatalogoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TareasCatalogoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TareasCatalogoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<TipoCobro> tipoCobro = const Value.absent(),
                Value<double?> tarifaDefecto = const Value.absent(),
                Value<int> duracionMin = const Value.absent(),
                Value<bool> llevarRestos = const Value.absent(),
                Value<double?> precioRestos = const Value.absent(),
                Value<double?> precioTotalDefecto = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => TareasCatalogoCompanion(
                id: id,
                nombre: nombre,
                icono: icono,
                color: color,
                tipoCobro: tipoCobro,
                tarifaDefecto: tarifaDefecto,
                duracionMin: duracionMin,
                llevarRestos: llevarRestos,
                precioRestos: precioRestos,
                precioTotalDefecto: precioTotalDefecto,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<String> icono = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<TipoCobro> tipoCobro = const Value.absent(),
                Value<double?> tarifaDefecto = const Value.absent(),
                Value<int> duracionMin = const Value.absent(),
                Value<bool> llevarRestos = const Value.absent(),
                Value<double?> precioRestos = const Value.absent(),
                Value<double?> precioTotalDefecto = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => TareasCatalogoCompanion.insert(
                id: id,
                nombre: nombre,
                icono: icono,
                color: color,
                tipoCobro: tipoCobro,
                tarifaDefecto: tarifaDefecto,
                duracionMin: duracionMin,
                llevarRestos: llevarRestos,
                precioRestos: precioRestos,
                precioTotalDefecto: precioTotalDefecto,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TareasCatalogoTable, TareasCatalogoData>(table),
                  $$TareasCatalogoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                citaTareasRefs = false,
                clienteTareasRutinariasRefs = false,
                tareaHerramientasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (citaTareasRefs) db.citaTareas,
                    if (clienteTareasRutinariasRefs) db.clienteTareasRutinarias,
                    if (tareaHerramientasRefs) db.tareaHerramientas,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (citaTareasRefs)
                        await $_getPrefetchedDataByColumns<
                          TareasCatalogoData,
                          $TareasCatalogoTable,
                          CitaTarea,
                          $CitaTareasTable
                        >(
                          currentTable: table,
                          referencedTable: $$TareasCatalogoTableReferences
                              ._citaTareasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TareasCatalogoTableReferences(
                                db,
                                table,
                                p0,
                              ).citaTareasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tarea_id',
                          typedResults: items,
                        ),
                      if (clienteTareasRutinariasRefs)
                        await $_getPrefetchedDataByColumns<
                          TareasCatalogoData,
                          $TareasCatalogoTable,
                          ClienteTareasRutinaria,
                          $ClienteTareasRutinariasTable
                        >(
                          currentTable: table,
                          referencedTable: $$TareasCatalogoTableReferences
                              ._clienteTareasRutinariasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TareasCatalogoTableReferences(
                                db,
                                table,
                                p0,
                              ).clienteTareasRutinariasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tarea_id',
                          typedResults: items,
                        ),
                      if (tareaHerramientasRefs)
                        await $_getPrefetchedDataByColumns<
                          TareasCatalogoData,
                          $TareasCatalogoTable,
                          TareaHerramienta,
                          $TareaHerramientasTable
                        >(
                          currentTable: table,
                          referencedTable: $$TareasCatalogoTableReferences
                              ._tareaHerramientasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TareasCatalogoTableReferences(
                                db,
                                table,
                                p0,
                              ).tareaHerramientasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tarea_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TareasCatalogoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TareasCatalogoTable,
      TareasCatalogoData,
      $$TareasCatalogoTableFilterComposer,
      $$TareasCatalogoTableOrderingComposer,
      $$TareasCatalogoTableAnnotationComposer,
      $$TareasCatalogoTableCreateCompanionBuilder,
      $$TareasCatalogoTableUpdateCompanionBuilder,
      (TareasCatalogoData, $$TareasCatalogoTableReferences),
      TareasCatalogoData,
      PrefetchHooks Function({
        bool citaTareasRefs,
        bool clienteTareasRutinariasRefs,
        bool tareaHerramientasRefs,
      })
    >;
typedef $$HerramientasTableCreateCompanionBuilder =
    HerramientasCompanion Function({
      Value<int> id,
      required String nombre,
      Value<bool> requiereMantenimiento,
      Value<double> horasTotales,
      Value<double> horasDesdeRevision,
      Value<int?> intervaloHoras,
      Value<DateTime?> ultimaRevision,
      Value<String?> notasTecnicas,
      Value<bool> activo,
    });
typedef $$HerramientasTableUpdateCompanionBuilder =
    HerramientasCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<bool> requiereMantenimiento,
      Value<double> horasTotales,
      Value<double> horasDesdeRevision,
      Value<int?> intervaloHoras,
      Value<DateTime?> ultimaRevision,
      Value<String?> notasTecnicas,
      Value<bool> activo,
    });

final class $$HerramientasTableReferences
    extends BaseReferences<_$AppDatabase, $HerramientasTable, Herramienta> {
  $$HerramientasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GastosTable, List<Gasto>> _gastosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gastos,
    aliasName: 'herramientas__id__gastos__herramienta_id',
  );

  $$GastosTableProcessedTableManager get gastosRefs {
    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.herramientaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gastosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CitaHerramientasTable, List<CitaHerramienta>>
  _citaHerramientasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaHerramientas,
    aliasName: 'herramientas__id__cita_herramientas__herramienta_id',
  );

  $$CitaHerramientasTableProcessedTableManager get citaHerramientasRefs {
    final manager = $$CitaHerramientasTableTableManager(
      $_db,
      $_db.citaHerramientas,
    ).filter((f) => f.herramientaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _citaHerramientasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TareaHerramientasTable, List<TareaHerramienta>>
  _tareaHerramientasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.tareaHerramientas,
        aliasName: 'herramientas__id__tarea_herramientas__herramienta_id',
      );

  $$TareaHerramientasTableProcessedTableManager get tareaHerramientasRefs {
    final manager = $$TareaHerramientasTableTableManager(
      $_db,
      $_db.tareaHerramientas,
    ).filter((f) => f.herramientaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tareaHerramientasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HerramientasTableFilterComposer
    extends Composer<_$AppDatabase, $HerramientasTable> {
  $$HerramientasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiereMantenimiento => $composableBuilder(
    column: $table.requiereMantenimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horasTotales => $composableBuilder(
    column: $table.horasTotales,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horasDesdeRevision => $composableBuilder(
    column: $table.horasDesdeRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervaloHoras => $composableBuilder(
    column: $table.intervaloHoras,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimaRevision => $composableBuilder(
    column: $table.ultimaRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notasTecnicas => $composableBuilder(
    column: $table.notasTecnicas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> gastosRefs(
    Expression<bool> Function($$GastosTableFilterComposer f) f,
  ) {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.herramientaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> citaHerramientasRefs(
    Expression<bool> Function($$CitaHerramientasTableFilterComposer f) f,
  ) {
    final $$CitaHerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaHerramientas,
      getReferencedColumn: (t) => t.herramientaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaHerramientasTableFilterComposer(
            $db: $db,
            $table: $db.citaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tareaHerramientasRefs(
    Expression<bool> Function($$TareaHerramientasTableFilterComposer f) f,
  ) {
    final $$TareaHerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tareaHerramientas,
      getReferencedColumn: (t) => t.herramientaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareaHerramientasTableFilterComposer(
            $db: $db,
            $table: $db.tareaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HerramientasTableOrderingComposer
    extends Composer<_$AppDatabase, $HerramientasTable> {
  $$HerramientasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiereMantenimiento => $composableBuilder(
    column: $table.requiereMantenimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horasTotales => $composableBuilder(
    column: $table.horasTotales,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horasDesdeRevision => $composableBuilder(
    column: $table.horasDesdeRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervaloHoras => $composableBuilder(
    column: $table.intervaloHoras,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimaRevision => $composableBuilder(
    column: $table.ultimaRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notasTecnicas => $composableBuilder(
    column: $table.notasTecnicas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HerramientasTableAnnotationComposer
    extends Composer<_$AppDatabase, $HerramientasTable> {
  $$HerramientasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get requiereMantenimiento => $composableBuilder(
    column: $table.requiereMantenimiento,
    builder: (column) => column,
  );

  GeneratedColumn<double> get horasTotales => $composableBuilder(
    column: $table.horasTotales,
    builder: (column) => column,
  );

  GeneratedColumn<double> get horasDesdeRevision => $composableBuilder(
    column: $table.horasDesdeRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervaloHoras => $composableBuilder(
    column: $table.intervaloHoras,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ultimaRevision => $composableBuilder(
    column: $table.ultimaRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notasTecnicas => $composableBuilder(
    column: $table.notasTecnicas,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> gastosRefs<T extends Object>(
    Expression<T> Function($$GastosTableAnnotationComposer a) f,
  ) {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.herramientaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> citaHerramientasRefs<T extends Object>(
    Expression<T> Function($$CitaHerramientasTableAnnotationComposer a) f,
  ) {
    final $$CitaHerramientasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaHerramientas,
      getReferencedColumn: (t) => t.herramientaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaHerramientasTableAnnotationComposer(
            $db: $db,
            $table: $db.citaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tareaHerramientasRefs<T extends Object>(
    Expression<T> Function($$TareaHerramientasTableAnnotationComposer a) f,
  ) {
    final $$TareaHerramientasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.tareaHerramientas,
          getReferencedColumn: (t) => t.herramientaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TareaHerramientasTableAnnotationComposer(
                $db: $db,
                $table: $db.tareaHerramientas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$HerramientasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HerramientasTable,
          Herramienta,
          $$HerramientasTableFilterComposer,
          $$HerramientasTableOrderingComposer,
          $$HerramientasTableAnnotationComposer,
          $$HerramientasTableCreateCompanionBuilder,
          $$HerramientasTableUpdateCompanionBuilder,
          (Herramienta, $$HerramientasTableReferences),
          Herramienta,
          PrefetchHooks Function({
            bool gastosRefs,
            bool citaHerramientasRefs,
            bool tareaHerramientasRefs,
          })
        > {
  $$HerramientasTableTableManager(_$AppDatabase db, $HerramientasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HerramientasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HerramientasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HerramientasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> requiereMantenimiento = const Value.absent(),
                Value<double> horasTotales = const Value.absent(),
                Value<double> horasDesdeRevision = const Value.absent(),
                Value<int?> intervaloHoras = const Value.absent(),
                Value<DateTime?> ultimaRevision = const Value.absent(),
                Value<String?> notasTecnicas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => HerramientasCompanion(
                id: id,
                nombre: nombre,
                requiereMantenimiento: requiereMantenimiento,
                horasTotales: horasTotales,
                horasDesdeRevision: horasDesdeRevision,
                intervaloHoras: intervaloHoras,
                ultimaRevision: ultimaRevision,
                notasTecnicas: notasTecnicas,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<bool> requiereMantenimiento = const Value.absent(),
                Value<double> horasTotales = const Value.absent(),
                Value<double> horasDesdeRevision = const Value.absent(),
                Value<int?> intervaloHoras = const Value.absent(),
                Value<DateTime?> ultimaRevision = const Value.absent(),
                Value<String?> notasTecnicas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => HerramientasCompanion.insert(
                id: id,
                nombre: nombre,
                requiereMantenimiento: requiereMantenimiento,
                horasTotales: horasTotales,
                horasDesdeRevision: horasDesdeRevision,
                intervaloHoras: intervaloHoras,
                ultimaRevision: ultimaRevision,
                notasTecnicas: notasTecnicas,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HerramientasTable, Herramienta>(table),
                  $$HerramientasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                gastosRefs = false,
                citaHerramientasRefs = false,
                tareaHerramientasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gastosRefs) db.gastos,
                    if (citaHerramientasRefs) db.citaHerramientas,
                    if (tareaHerramientasRefs) db.tareaHerramientas,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gastosRefs)
                        await $_getPrefetchedDataByColumns<
                          Herramienta,
                          $HerramientasTable,
                          Gasto,
                          $GastosTable
                        >(
                          currentTable: table,
                          referencedTable: $$HerramientasTableReferences
                              ._gastosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HerramientasTableReferences(
                                db,
                                table,
                                p0,
                              ).gastosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'herramienta_id',
                          typedResults: items,
                        ),
                      if (citaHerramientasRefs)
                        await $_getPrefetchedDataByColumns<
                          Herramienta,
                          $HerramientasTable,
                          CitaHerramienta,
                          $CitaHerramientasTable
                        >(
                          currentTable: table,
                          referencedTable: $$HerramientasTableReferences
                              ._citaHerramientasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HerramientasTableReferences(
                                db,
                                table,
                                p0,
                              ).citaHerramientasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'herramienta_id',
                          typedResults: items,
                        ),
                      if (tareaHerramientasRefs)
                        await $_getPrefetchedDataByColumns<
                          Herramienta,
                          $HerramientasTable,
                          TareaHerramienta,
                          $TareaHerramientasTable
                        >(
                          currentTable: table,
                          referencedTable: $$HerramientasTableReferences
                              ._tareaHerramientasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HerramientasTableReferences(
                                db,
                                table,
                                p0,
                              ).tareaHerramientasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'herramienta_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HerramientasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HerramientasTable,
      Herramienta,
      $$HerramientasTableFilterComposer,
      $$HerramientasTableOrderingComposer,
      $$HerramientasTableAnnotationComposer,
      $$HerramientasTableCreateCompanionBuilder,
      $$HerramientasTableUpdateCompanionBuilder,
      (Herramienta, $$HerramientasTableReferences),
      Herramienta,
      PrefetchHooks Function({
        bool gastosRefs,
        bool citaHerramientasRefs,
        bool tareaHerramientasRefs,
      })
    >;
typedef $$AyudantesTableCreateCompanionBuilder = AyudantesCompanion Function({
  Value<int> id,
  required String nombre,
  Value<String?> telefono,
  Value<double?> tarifaHora,
  Value<int?> valoracion,
  Value<String?> notas,
  Value<bool> activo,
});
typedef $$AyudantesTableUpdateCompanionBuilder = AyudantesCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<String?> telefono,
  Value<double?> tarifaHora,
  Value<int?> valoracion,
  Value<String?> notas,
  Value<bool> activo,
});

final class $$AyudantesTableReferences
    extends BaseReferences<_$AppDatabase, $AyudantesTable, Ayudante> {
  $$AyudantesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CitaAyudantesTable, List<CitaAyudante>>
  _citaAyudantesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaAyudantes,
    aliasName: 'ayudantes__id__cita_ayudantes__ayudante_id',
  );

  $$CitaAyudantesTableProcessedTableManager get citaAyudantesRefs {
    final manager = $$CitaAyudantesTableTableManager(
      $_db,
      $_db.citaAyudantes,
    ).filter((f) => f.ayudanteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_citaAyudantesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AyudantesTableFilterComposer
    extends Composer<_$AppDatabase, $AyudantesTable> {
  $$AyudantesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tarifaHora => $composableBuilder(
    column: $table.tarifaHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valoracion => $composableBuilder(
    column: $table.valoracion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> citaAyudantesRefs(
    Expression<bool> Function($$CitaAyudantesTableFilterComposer f) f,
  ) {
    final $$CitaAyudantesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaAyudantes,
      getReferencedColumn: (t) => t.ayudanteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaAyudantesTableFilterComposer(
            $db: $db,
            $table: $db.citaAyudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AyudantesTableOrderingComposer
    extends Composer<_$AppDatabase, $AyudantesTable> {
  $$AyudantesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tarifaHora => $composableBuilder(
    column: $table.tarifaHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valoracion => $composableBuilder(
    column: $table.valoracion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AyudantesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AyudantesTable> {
  $$AyudantesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<double> get tarifaHora => $composableBuilder(
    column: $table.tarifaHora,
    builder: (column) => column,
  );

  GeneratedColumn<int> get valoracion => $composableBuilder(
    column: $table.valoracion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> citaAyudantesRefs<T extends Object>(
    Expression<T> Function($$CitaAyudantesTableAnnotationComposer a) f,
  ) {
    final $$CitaAyudantesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaAyudantes,
      getReferencedColumn: (t) => t.ayudanteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaAyudantesTableAnnotationComposer(
            $db: $db,
            $table: $db.citaAyudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AyudantesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AyudantesTable,
          Ayudante,
          $$AyudantesTableFilterComposer,
          $$AyudantesTableOrderingComposer,
          $$AyudantesTableAnnotationComposer,
          $$AyudantesTableCreateCompanionBuilder,
          $$AyudantesTableUpdateCompanionBuilder,
          (Ayudante, $$AyudantesTableReferences),
          Ayudante,
          PrefetchHooks Function({bool citaAyudantesRefs})
        > {
  $$AyudantesTableTableManager(_$AppDatabase db, $AyudantesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AyudantesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AyudantesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AyudantesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<double?> tarifaHora = const Value.absent(),
                Value<int?> valoracion = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => AyudantesCompanion(
                id: id,
                nombre: nombre,
                telefono: telefono,
                tarifaHora: tarifaHora,
                valoracion: valoracion,
                notas: notas,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<String?> telefono = const Value.absent(),
                Value<double?> tarifaHora = const Value.absent(),
                Value<int?> valoracion = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => AyudantesCompanion.insert(
                id: id,
                nombre: nombre,
                telefono: telefono,
                tarifaHora: tarifaHora,
                valoracion: valoracion,
                notas: notas,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AyudantesTable, Ayudante>(table),
                  $$AyudantesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({citaAyudantesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (citaAyudantesRefs) db.citaAyudantes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (citaAyudantesRefs)
                    await $_getPrefetchedDataByColumns<
                      Ayudante,
                      $AyudantesTable,
                      CitaAyudante,
                      $CitaAyudantesTable
                    >(
                      currentTable: table,
                      referencedTable: $$AyudantesTableReferences
                          ._citaAyudantesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AyudantesTableReferences(
                            db,
                            table,
                            p0,
                          ).citaAyudantesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'ayudante_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AyudantesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AyudantesTable,
      Ayudante,
      $$AyudantesTableFilterComposer,
      $$AyudantesTableOrderingComposer,
      $$AyudantesTableAnnotationComposer,
      $$AyudantesTableCreateCompanionBuilder,
      $$AyudantesTableUpdateCompanionBuilder,
      (Ayudante, $$AyudantesTableReferences),
      Ayudante,
      PrefetchHooks Function({bool citaAyudantesRefs})
    >;
typedef $$CitasTableCreateCompanionBuilder = CitasCompanion Function({
  Value<int> id,
  required int clienteId,
  required DateTime fechaInicio,
  required DateTime fechaFin,
  Value<int?> duracionRealMin,
  Value<EstadoCita> estado,
  Value<bool> llevarRestos,
  Value<double?> precioRestos,
  Value<double?> importeFinal,
  Value<DateTime?> fechaCobro,
  Value<String?> notas,
});
typedef $$CitasTableUpdateCompanionBuilder = CitasCompanion Function({
  Value<int> id,
  Value<int> clienteId,
  Value<DateTime> fechaInicio,
  Value<DateTime> fechaFin,
  Value<int?> duracionRealMin,
  Value<EstadoCita> estado,
  Value<bool> llevarRestos,
  Value<double?> precioRestos,
  Value<double?> importeFinal,
  Value<DateTime?> fechaCobro,
  Value<String?> notas,
});

final class $$CitasTableReferences
    extends BaseReferences<_$AppDatabase, $CitasTable, Cita> {
  $$CitasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTable _clienteIdTable(_$AppDatabase db) =>
      db.clientes.createAlias('citas__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$GastosTable, List<Gasto>> _gastosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gastos,
    aliasName: 'citas__id__gastos__cita_id',
  );

  $$GastosTableProcessedTableManager get gastosRefs {
    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.citaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gastosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CitaTareasTable, List<CitaTarea>>
  _citaTareasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaTareas,
    aliasName: 'citas__id__cita_tareas__cita_id',
  );

  $$CitaTareasTableProcessedTableManager get citaTareasRefs {
    final manager = $$CitaTareasTableTableManager(
      $_db,
      $_db.citaTareas,
    ).filter((f) => f.citaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_citaTareasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CitaAyudantesTable, List<CitaAyudante>>
  _citaAyudantesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaAyudantes,
    aliasName: 'citas__id__cita_ayudantes__cita_id',
  );

  $$CitaAyudantesTableProcessedTableManager get citaAyudantesRefs {
    final manager = $$CitaAyudantesTableTableManager(
      $_db,
      $_db.citaAyudantes,
    ).filter((f) => f.citaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_citaAyudantesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CitaHerramientasTable, List<CitaHerramienta>>
  _citaHerramientasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.citaHerramientas,
    aliasName: 'citas__id__cita_herramientas__cita_id',
  );

  $$CitaHerramientasTableProcessedTableManager get citaHerramientasRefs {
    final manager = $$CitaHerramientasTableTableManager(
      $_db,
      $_db.citaHerramientas,
    ).filter((f) => f.citaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _citaHerramientasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CitasTableFilterComposer extends Composer<_$AppDatabase, $CitasTable> {
  $$CitasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracionRealMin => $composableBuilder(
    column: $table.duracionRealMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstadoCita, EstadoCita, int> get estado =>
      $composableBuilder(
        column: $table.estado,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get importeFinal => $composableBuilder(
    column: $table.importeFinal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCobro => $composableBuilder(
    column: $table.fechaCobro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> gastosRefs(
    Expression<bool> Function($$GastosTableFilterComposer f) f,
  ) {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> citaTareasRefs(
    Expression<bool> Function($$CitaTareasTableFilterComposer f) f,
  ) {
    final $$CitaTareasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaTareas,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaTareasTableFilterComposer(
            $db: $db,
            $table: $db.citaTareas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> citaAyudantesRefs(
    Expression<bool> Function($$CitaAyudantesTableFilterComposer f) f,
  ) {
    final $$CitaAyudantesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaAyudantes,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaAyudantesTableFilterComposer(
            $db: $db,
            $table: $db.citaAyudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> citaHerramientasRefs(
    Expression<bool> Function($$CitaHerramientasTableFilterComposer f) f,
  ) {
    final $$CitaHerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaHerramientas,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaHerramientasTableFilterComposer(
            $db: $db,
            $table: $db.citaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CitasTableOrderingComposer
    extends Composer<_$AppDatabase, $CitasTable> {
  $$CitasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracionRealMin => $composableBuilder(
    column: $table.duracionRealMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get importeFinal => $composableBuilder(
    column: $table.importeFinal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCobro => $composableBuilder(
    column: $table.fechaCobro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CitasTable> {
  $$CitasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<int> get duracionRealMin => $composableBuilder(
    column: $table.duracionRealMin,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<EstadoCita, int> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get llevarRestos => $composableBuilder(
    column: $table.llevarRestos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioRestos => $composableBuilder(
    column: $table.precioRestos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get importeFinal => $composableBuilder(
    column: $table.importeFinal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaCobro => $composableBuilder(
    column: $table.fechaCobro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> gastosRefs<T extends Object>(
    Expression<T> Function($$GastosTableAnnotationComposer a) f,
  ) {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> citaTareasRefs<T extends Object>(
    Expression<T> Function($$CitaTareasTableAnnotationComposer a) f,
  ) {
    final $$CitaTareasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaTareas,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaTareasTableAnnotationComposer(
            $db: $db,
            $table: $db.citaTareas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> citaAyudantesRefs<T extends Object>(
    Expression<T> Function($$CitaAyudantesTableAnnotationComposer a) f,
  ) {
    final $$CitaAyudantesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaAyudantes,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaAyudantesTableAnnotationComposer(
            $db: $db,
            $table: $db.citaAyudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> citaHerramientasRefs<T extends Object>(
    Expression<T> Function($$CitaHerramientasTableAnnotationComposer a) f,
  ) {
    final $$CitaHerramientasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.citaHerramientas,
      getReferencedColumn: (t) => t.citaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitaHerramientasTableAnnotationComposer(
            $db: $db,
            $table: $db.citaHerramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CitasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CitasTable,
          Cita,
          $$CitasTableFilterComposer,
          $$CitasTableOrderingComposer,
          $$CitasTableAnnotationComposer,
          $$CitasTableCreateCompanionBuilder,
          $$CitasTableUpdateCompanionBuilder,
          (Cita, $$CitasTableReferences),
          Cita,
          PrefetchHooks Function({
            bool clienteId,
            bool gastosRefs,
            bool citaTareasRefs,
            bool citaAyudantesRefs,
            bool citaHerramientasRefs,
          })
        > {
  $$CitasTableTableManager(_$AppDatabase db, $CitasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<DateTime> fechaInicio = const Value.absent(),
                Value<DateTime> fechaFin = const Value.absent(),
                Value<int?> duracionRealMin = const Value.absent(),
                Value<EstadoCita> estado = const Value.absent(),
                Value<bool> llevarRestos = const Value.absent(),
                Value<double?> precioRestos = const Value.absent(),
                Value<double?> importeFinal = const Value.absent(),
                Value<DateTime?> fechaCobro = const Value.absent(),
                Value<String?> notas = const Value.absent(),
              }) => CitasCompanion(
                id: id,
                clienteId: clienteId,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                duracionRealMin: duracionRealMin,
                estado: estado,
                llevarRestos: llevarRestos,
                precioRestos: precioRestos,
                importeFinal: importeFinal,
                fechaCobro: fechaCobro,
                notas: notas,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clienteId,
                required DateTime fechaInicio,
                required DateTime fechaFin,
                Value<int?> duracionRealMin = const Value.absent(),
                Value<EstadoCita> estado = const Value.absent(),
                Value<bool> llevarRestos = const Value.absent(),
                Value<double?> precioRestos = const Value.absent(),
                Value<double?> importeFinal = const Value.absent(),
                Value<DateTime?> fechaCobro = const Value.absent(),
                Value<String?> notas = const Value.absent(),
              }) => CitasCompanion.insert(
                id: id,
                clienteId: clienteId,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                duracionRealMin: duracionRealMin,
                estado: estado,
                llevarRestos: llevarRestos,
                precioRestos: precioRestos,
                importeFinal: importeFinal,
                fechaCobro: fechaCobro,
                notas: notas,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CitasTable, Cita>(table),
                  $$CitasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                clienteId = false,
                gastosRefs = false,
                citaTareasRefs = false,
                citaAyudantesRefs = false,
                citaHerramientasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gastosRefs) db.gastos,
                    if (citaTareasRefs) db.citaTareas,
                    if (citaAyudantesRefs) db.citaAyudantes,
                    if (citaHerramientasRefs) db.citaHerramientas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.clienteId,
                            referencedTable: $$CitasTableReferences
                                ._clienteIdTable(db),
                            referencedColumn: $$CitasTableReferences
                                ._clienteIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gastosRefs)
                        await $_getPrefetchedDataByColumns<
                          Cita,
                          $CitasTable,
                          Gasto,
                          $GastosTable
                        >(
                          currentTable: table,
                          referencedTable: $$CitasTableReferences
                              ._gastosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CitasTableReferences(db, table, p0).gastosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cita_id',
                          typedResults: items,
                        ),
                      if (citaTareasRefs)
                        await $_getPrefetchedDataByColumns<
                          Cita,
                          $CitasTable,
                          CitaTarea,
                          $CitaTareasTable
                        >(
                          currentTable: table,
                          referencedTable: $$CitasTableReferences
                              ._citaTareasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CitasTableReferences(
                                db,
                                table,
                                p0,
                              ).citaTareasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cita_id',
                          typedResults: items,
                        ),
                      if (citaAyudantesRefs)
                        await $_getPrefetchedDataByColumns<
                          Cita,
                          $CitasTable,
                          CitaAyudante,
                          $CitaAyudantesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CitasTableReferences
                              ._citaAyudantesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CitasTableReferences(
                                db,
                                table,
                                p0,
                              ).citaAyudantesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cita_id',
                          typedResults: items,
                        ),
                      if (citaHerramientasRefs)
                        await $_getPrefetchedDataByColumns<
                          Cita,
                          $CitasTable,
                          CitaHerramienta,
                          $CitaHerramientasTable
                        >(
                          currentTable: table,
                          referencedTable: $$CitasTableReferences
                              ._citaHerramientasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CitasTableReferences(
                                db,
                                table,
                                p0,
                              ).citaHerramientasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cita_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CitasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CitasTable,
      Cita,
      $$CitasTableFilterComposer,
      $$CitasTableOrderingComposer,
      $$CitasTableAnnotationComposer,
      $$CitasTableCreateCompanionBuilder,
      $$CitasTableUpdateCompanionBuilder,
      (Cita, $$CitasTableReferences),
      Cita,
      PrefetchHooks Function({
        bool clienteId,
        bool gastosRefs,
        bool citaTareasRefs,
        bool citaAyudantesRefs,
        bool citaHerramientasRefs,
      })
    >;
typedef $$GastosTableCreateCompanionBuilder = GastosCompanion Function({
  Value<int> id,
  required DateTime fecha,
  required double importe,
  required CategoriaGasto categoria,
  Value<String?> nota,
  Value<String?> fotoTicketPath,
  Value<int?> citaId,
  Value<int?> herramientaId,
});
typedef $$GastosTableUpdateCompanionBuilder = GastosCompanion Function({
  Value<int> id,
  Value<DateTime> fecha,
  Value<double> importe,
  Value<CategoriaGasto> categoria,
  Value<String?> nota,
  Value<String?> fotoTicketPath,
  Value<int?> citaId,
  Value<int?> herramientaId,
});

final class $$GastosTableReferences
    extends BaseReferences<_$AppDatabase, $GastosTable, Gasto> {
  $$GastosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CitasTable _citaIdTable(_$AppDatabase db) =>
      db.citas.createAlias('gastos__cita_id__citas__id');

  $$CitasTableProcessedTableManager? get citaId {
    final $_column = $_itemColumn<int>('cita_id');
    if ($_column == null) return null;
    final manager = $$CitasTableTableManager(
      $_db,
      $_db.citas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_citaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HerramientasTable _herramientaIdTable(_$AppDatabase db) =>
      db.herramientas.createAlias('gastos__herramienta_id__herramientas__id');

  $$HerramientasTableProcessedTableManager? get herramientaId {
    final $_column = $_itemColumn<int>('herramienta_id');
    if ($_column == null) return null;
    final manager = $$HerramientasTableTableManager(
      $_db,
      $_db.herramientas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_herramientaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GastosTableFilterComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get importe => $composableBuilder(
    column: $table.importe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CategoriaGasto, CategoriaGasto, int>
  get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoTicketPath => $composableBuilder(
    column: $table.fotoTicketPath,
    builder: (column) => ColumnFilters(column),
  );

  $$CitasTableFilterComposer get citaId {
    final $$CitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableFilterComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableFilterComposer get herramientaId {
    final $$HerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableFilterComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GastosTableOrderingComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get importe => $composableBuilder(
    column: $table.importe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoTicketPath => $composableBuilder(
    column: $table.fotoTicketPath,
    builder: (column) => ColumnOrderings(column),
  );

  $$CitasTableOrderingComposer get citaId {
    final $$CitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableOrderingComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableOrderingComposer get herramientaId {
    final $$HerramientasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableOrderingComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GastosTableAnnotationComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<double> get importe =>
      $composableBuilder(column: $table.importe, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CategoriaGasto, int> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  GeneratedColumn<String> get fotoTicketPath => $composableBuilder(
    column: $table.fotoTicketPath,
    builder: (column) => column,
  );

  $$CitasTableAnnotationComposer get citaId {
    final $$CitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableAnnotationComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableAnnotationComposer get herramientaId {
    final $$HerramientasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableAnnotationComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GastosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GastosTable,
          Gasto,
          $$GastosTableFilterComposer,
          $$GastosTableOrderingComposer,
          $$GastosTableAnnotationComposer,
          $$GastosTableCreateCompanionBuilder,
          $$GastosTableUpdateCompanionBuilder,
          (Gasto, $$GastosTableReferences),
          Gasto,
          PrefetchHooks Function({bool citaId, bool herramientaId})
        > {
  $$GastosTableTableManager(_$AppDatabase db, $GastosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GastosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GastosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GastosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<double> importe = const Value.absent(),
                Value<CategoriaGasto> categoria = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<String?> fotoTicketPath = const Value.absent(),
                Value<int?> citaId = const Value.absent(),
                Value<int?> herramientaId = const Value.absent(),
              }) => GastosCompanion(
                id: id,
                fecha: fecha,
                importe: importe,
                categoria: categoria,
                nota: nota,
                fotoTicketPath: fotoTicketPath,
                citaId: citaId,
                herramientaId: herramientaId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime fecha,
                required double importe,
                required CategoriaGasto categoria,
                Value<String?> nota = const Value.absent(),
                Value<String?> fotoTicketPath = const Value.absent(),
                Value<int?> citaId = const Value.absent(),
                Value<int?> herramientaId = const Value.absent(),
              }) => GastosCompanion.insert(
                id: id,
                fecha: fecha,
                importe: importe,
                categoria: categoria,
                nota: nota,
                fotoTicketPath: fotoTicketPath,
                citaId: citaId,
                herramientaId: herramientaId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GastosTable, Gasto>(table),
                  $$GastosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({citaId = false, herramientaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (citaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.citaId,
                        referencedTable: $$GastosTableReferences._citaIdTable(
                          db,
                        ),
                        referencedColumn: $$GastosTableReferences
                            ._citaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (herramientaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.herramientaId,
                        referencedTable: $$GastosTableReferences
                            ._herramientaIdTable(db),
                        referencedColumn: $$GastosTableReferences
                            ._herramientaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$GastosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GastosTable,
      Gasto,
      $$GastosTableFilterComposer,
      $$GastosTableOrderingComposer,
      $$GastosTableAnnotationComposer,
      $$GastosTableCreateCompanionBuilder,
      $$GastosTableUpdateCompanionBuilder,
      (Gasto, $$GastosTableReferences),
      Gasto,
      PrefetchHooks Function({bool citaId, bool herramientaId})
    >;
typedef $$CitaTareasTableCreateCompanionBuilder = CitaTareasCompanion Function({
  Value<int> id,
  required int citaId,
  required int tareaId,
  required String nombreGuardado,
  Value<double?> precioGuardado,
});
typedef $$CitaTareasTableUpdateCompanionBuilder = CitaTareasCompanion Function({
  Value<int> id,
  Value<int> citaId,
  Value<int> tareaId,
  Value<String> nombreGuardado,
  Value<double?> precioGuardado,
});

final class $$CitaTareasTableReferences
    extends BaseReferences<_$AppDatabase, $CitaTareasTable, CitaTarea> {
  $$CitaTareasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CitasTable _citaIdTable(_$AppDatabase db) =>
      db.citas.createAlias('cita_tareas__cita_id__citas__id');

  $$CitasTableProcessedTableManager get citaId {
    final $_column = $_itemColumn<int>('cita_id')!;

    final manager = $$CitasTableTableManager(
      $_db,
      $_db.citas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_citaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TareasCatalogoTable _tareaIdTable(_$AppDatabase db) => db
      .tareasCatalogo
      .createAlias('cita_tareas__tarea_id__tareas_catalogo__id');

  $$TareasCatalogoTableProcessedTableManager get tareaId {
    final $_column = $_itemColumn<int>('tarea_id')!;

    final manager = $$TareasCatalogoTableTableManager(
      $_db,
      $_db.tareasCatalogo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tareaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CitaTareasTableFilterComposer
    extends Composer<_$AppDatabase, $CitaTareasTable> {
  $$CitaTareasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreGuardado => $composableBuilder(
    column: $table.nombreGuardado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioGuardado => $composableBuilder(
    column: $table.precioGuardado,
    builder: (column) => ColumnFilters(column),
  );

  $$CitasTableFilterComposer get citaId {
    final $$CitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableFilterComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableFilterComposer get tareaId {
    final $$TareasCatalogoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableFilterComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaTareasTableOrderingComposer
    extends Composer<_$AppDatabase, $CitaTareasTable> {
  $$CitaTareasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreGuardado => $composableBuilder(
    column: $table.nombreGuardado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioGuardado => $composableBuilder(
    column: $table.precioGuardado,
    builder: (column) => ColumnOrderings(column),
  );

  $$CitasTableOrderingComposer get citaId {
    final $$CitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableOrderingComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableOrderingComposer get tareaId {
    final $$TareasCatalogoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableOrderingComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaTareasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CitaTareasTable> {
  $$CitaTareasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombreGuardado => $composableBuilder(
    column: $table.nombreGuardado,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioGuardado => $composableBuilder(
    column: $table.precioGuardado,
    builder: (column) => column,
  );

  $$CitasTableAnnotationComposer get citaId {
    final $$CitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableAnnotationComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableAnnotationComposer get tareaId {
    final $$TareasCatalogoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableAnnotationComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaTareasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CitaTareasTable,
          CitaTarea,
          $$CitaTareasTableFilterComposer,
          $$CitaTareasTableOrderingComposer,
          $$CitaTareasTableAnnotationComposer,
          $$CitaTareasTableCreateCompanionBuilder,
          $$CitaTareasTableUpdateCompanionBuilder,
          (CitaTarea, $$CitaTareasTableReferences),
          CitaTarea,
          PrefetchHooks Function({bool citaId, bool tareaId})
        > {
  $$CitaTareasTableTableManager(_$AppDatabase db, $CitaTareasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitaTareasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitaTareasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitaTareasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> citaId = const Value.absent(),
                Value<int> tareaId = const Value.absent(),
                Value<String> nombreGuardado = const Value.absent(),
                Value<double?> precioGuardado = const Value.absent(),
              }) => CitaTareasCompanion(
                id: id,
                citaId: citaId,
                tareaId: tareaId,
                nombreGuardado: nombreGuardado,
                precioGuardado: precioGuardado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int citaId,
                required int tareaId,
                required String nombreGuardado,
                Value<double?> precioGuardado = const Value.absent(),
              }) => CitaTareasCompanion.insert(
                id: id,
                citaId: citaId,
                tareaId: tareaId,
                nombreGuardado: nombreGuardado,
                precioGuardado: precioGuardado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CitaTareasTable, CitaTarea>(table),
                  $$CitaTareasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({citaId = false, tareaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (citaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.citaId,
                        referencedTable: $$CitaTareasTableReferences
                            ._citaIdTable(db),
                        referencedColumn: $$CitaTareasTableReferences
                            ._citaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tareaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tareaId,
                        referencedTable: $$CitaTareasTableReferences
                            ._tareaIdTable(db),
                        referencedColumn: $$CitaTareasTableReferences
                            ._tareaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CitaTareasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CitaTareasTable,
      CitaTarea,
      $$CitaTareasTableFilterComposer,
      $$CitaTareasTableOrderingComposer,
      $$CitaTareasTableAnnotationComposer,
      $$CitaTareasTableCreateCompanionBuilder,
      $$CitaTareasTableUpdateCompanionBuilder,
      (CitaTarea, $$CitaTareasTableReferences),
      CitaTarea,
      PrefetchHooks Function({bool citaId, bool tareaId})
    >;
typedef $$CitaAyudantesTableCreateCompanionBuilder =
    CitaAyudantesCompanion Function({
      Value<int> id,
      required int citaId,
      required int ayudanteId,
      Value<double?> horasTrabajadas,
      Value<double?> costeAyudante,
      Value<bool> pagado,
    });
typedef $$CitaAyudantesTableUpdateCompanionBuilder =
    CitaAyudantesCompanion Function({
      Value<int> id,
      Value<int> citaId,
      Value<int> ayudanteId,
      Value<double?> horasTrabajadas,
      Value<double?> costeAyudante,
      Value<bool> pagado,
    });

final class $$CitaAyudantesTableReferences
    extends BaseReferences<_$AppDatabase, $CitaAyudantesTable, CitaAyudante> {
  $$CitaAyudantesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CitasTable _citaIdTable(_$AppDatabase db) =>
      db.citas.createAlias('cita_ayudantes__cita_id__citas__id');

  $$CitasTableProcessedTableManager get citaId {
    final $_column = $_itemColumn<int>('cita_id')!;

    final manager = $$CitasTableTableManager(
      $_db,
      $_db.citas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_citaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AyudantesTable _ayudanteIdTable(_$AppDatabase db) =>
      db.ayudantes.createAlias('cita_ayudantes__ayudante_id__ayudantes__id');

  $$AyudantesTableProcessedTableManager get ayudanteId {
    final $_column = $_itemColumn<int>('ayudante_id')!;

    final manager = $$AyudantesTableTableManager(
      $_db,
      $_db.ayudantes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ayudanteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CitaAyudantesTableFilterComposer
    extends Composer<_$AppDatabase, $CitaAyudantesTable> {
  $$CitaAyudantesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horasTrabajadas => $composableBuilder(
    column: $table.horasTrabajadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get costeAyudante => $composableBuilder(
    column: $table.costeAyudante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pagado => $composableBuilder(
    column: $table.pagado,
    builder: (column) => ColumnFilters(column),
  );

  $$CitasTableFilterComposer get citaId {
    final $$CitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableFilterComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AyudantesTableFilterComposer get ayudanteId {
    final $$AyudantesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ayudanteId,
      referencedTable: $db.ayudantes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AyudantesTableFilterComposer(
            $db: $db,
            $table: $db.ayudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaAyudantesTableOrderingComposer
    extends Composer<_$AppDatabase, $CitaAyudantesTable> {
  $$CitaAyudantesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horasTrabajadas => $composableBuilder(
    column: $table.horasTrabajadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get costeAyudante => $composableBuilder(
    column: $table.costeAyudante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pagado => $composableBuilder(
    column: $table.pagado,
    builder: (column) => ColumnOrderings(column),
  );

  $$CitasTableOrderingComposer get citaId {
    final $$CitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableOrderingComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AyudantesTableOrderingComposer get ayudanteId {
    final $$AyudantesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ayudanteId,
      referencedTable: $db.ayudantes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AyudantesTableOrderingComposer(
            $db: $db,
            $table: $db.ayudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaAyudantesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CitaAyudantesTable> {
  $$CitaAyudantesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get horasTrabajadas => $composableBuilder(
    column: $table.horasTrabajadas,
    builder: (column) => column,
  );

  GeneratedColumn<double> get costeAyudante => $composableBuilder(
    column: $table.costeAyudante,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pagado =>
      $composableBuilder(column: $table.pagado, builder: (column) => column);

  $$CitasTableAnnotationComposer get citaId {
    final $$CitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableAnnotationComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AyudantesTableAnnotationComposer get ayudanteId {
    final $$AyudantesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ayudanteId,
      referencedTable: $db.ayudantes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AyudantesTableAnnotationComposer(
            $db: $db,
            $table: $db.ayudantes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaAyudantesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CitaAyudantesTable,
          CitaAyudante,
          $$CitaAyudantesTableFilterComposer,
          $$CitaAyudantesTableOrderingComposer,
          $$CitaAyudantesTableAnnotationComposer,
          $$CitaAyudantesTableCreateCompanionBuilder,
          $$CitaAyudantesTableUpdateCompanionBuilder,
          (CitaAyudante, $$CitaAyudantesTableReferences),
          CitaAyudante,
          PrefetchHooks Function({bool citaId, bool ayudanteId})
        > {
  $$CitaAyudantesTableTableManager(_$AppDatabase db, $CitaAyudantesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitaAyudantesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitaAyudantesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitaAyudantesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> citaId = const Value.absent(),
                Value<int> ayudanteId = const Value.absent(),
                Value<double?> horasTrabajadas = const Value.absent(),
                Value<double?> costeAyudante = const Value.absent(),
                Value<bool> pagado = const Value.absent(),
              }) => CitaAyudantesCompanion(
                id: id,
                citaId: citaId,
                ayudanteId: ayudanteId,
                horasTrabajadas: horasTrabajadas,
                costeAyudante: costeAyudante,
                pagado: pagado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int citaId,
                required int ayudanteId,
                Value<double?> horasTrabajadas = const Value.absent(),
                Value<double?> costeAyudante = const Value.absent(),
                Value<bool> pagado = const Value.absent(),
              }) => CitaAyudantesCompanion.insert(
                id: id,
                citaId: citaId,
                ayudanteId: ayudanteId,
                horasTrabajadas: horasTrabajadas,
                costeAyudante: costeAyudante,
                pagado: pagado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CitaAyudantesTable, CitaAyudante>(table),
                  $$CitaAyudantesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({citaId = false, ayudanteId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (citaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.citaId,
                        referencedTable: $$CitaAyudantesTableReferences
                            ._citaIdTable(db),
                        referencedColumn: $$CitaAyudantesTableReferences
                            ._citaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (ayudanteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ayudanteId,
                        referencedTable: $$CitaAyudantesTableReferences
                            ._ayudanteIdTable(db),
                        referencedColumn: $$CitaAyudantesTableReferences
                            ._ayudanteIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CitaAyudantesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CitaAyudantesTable,
      CitaAyudante,
      $$CitaAyudantesTableFilterComposer,
      $$CitaAyudantesTableOrderingComposer,
      $$CitaAyudantesTableAnnotationComposer,
      $$CitaAyudantesTableCreateCompanionBuilder,
      $$CitaAyudantesTableUpdateCompanionBuilder,
      (CitaAyudante, $$CitaAyudantesTableReferences),
      CitaAyudante,
      PrefetchHooks Function({bool citaId, bool ayudanteId})
    >;
typedef $$CitaHerramientasTableCreateCompanionBuilder =
    CitaHerramientasCompanion Function({
      Value<int> id,
      required int citaId,
      required int herramientaId,
      Value<double?> horasUso,
    });
typedef $$CitaHerramientasTableUpdateCompanionBuilder =
    CitaHerramientasCompanion Function({
      Value<int> id,
      Value<int> citaId,
      Value<int> herramientaId,
      Value<double?> horasUso,
    });

final class $$CitaHerramientasTableReferences
    extends
        BaseReferences<_$AppDatabase, $CitaHerramientasTable, CitaHerramienta> {
  $$CitaHerramientasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CitasTable _citaIdTable(_$AppDatabase db) =>
      db.citas.createAlias('cita_herramientas__cita_id__citas__id');

  $$CitasTableProcessedTableManager get citaId {
    final $_column = $_itemColumn<int>('cita_id')!;

    final manager = $$CitasTableTableManager(
      $_db,
      $_db.citas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_citaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HerramientasTable _herramientaIdTable(_$AppDatabase db) => db
      .herramientas
      .createAlias('cita_herramientas__herramienta_id__herramientas__id');

  $$HerramientasTableProcessedTableManager get herramientaId {
    final $_column = $_itemColumn<int>('herramienta_id')!;

    final manager = $$HerramientasTableTableManager(
      $_db,
      $_db.herramientas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_herramientaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CitaHerramientasTableFilterComposer
    extends Composer<_$AppDatabase, $CitaHerramientasTable> {
  $$CitaHerramientasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horasUso => $composableBuilder(
    column: $table.horasUso,
    builder: (column) => ColumnFilters(column),
  );

  $$CitasTableFilterComposer get citaId {
    final $$CitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableFilterComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableFilterComposer get herramientaId {
    final $$HerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableFilterComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaHerramientasTableOrderingComposer
    extends Composer<_$AppDatabase, $CitaHerramientasTable> {
  $$CitaHerramientasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horasUso => $composableBuilder(
    column: $table.horasUso,
    builder: (column) => ColumnOrderings(column),
  );

  $$CitasTableOrderingComposer get citaId {
    final $$CitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableOrderingComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableOrderingComposer get herramientaId {
    final $$HerramientasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableOrderingComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaHerramientasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CitaHerramientasTable> {
  $$CitaHerramientasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get horasUso =>
      $composableBuilder(column: $table.horasUso, builder: (column) => column);

  $$CitasTableAnnotationComposer get citaId {
    final $$CitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.citaId,
      referencedTable: $db.citas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CitasTableAnnotationComposer(
            $db: $db,
            $table: $db.citas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableAnnotationComposer get herramientaId {
    final $$HerramientasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableAnnotationComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CitaHerramientasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CitaHerramientasTable,
          CitaHerramienta,
          $$CitaHerramientasTableFilterComposer,
          $$CitaHerramientasTableOrderingComposer,
          $$CitaHerramientasTableAnnotationComposer,
          $$CitaHerramientasTableCreateCompanionBuilder,
          $$CitaHerramientasTableUpdateCompanionBuilder,
          (CitaHerramienta, $$CitaHerramientasTableReferences),
          CitaHerramienta,
          PrefetchHooks Function({bool citaId, bool herramientaId})
        > {
  $$CitaHerramientasTableTableManager(
    _$AppDatabase db,
    $CitaHerramientasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitaHerramientasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitaHerramientasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitaHerramientasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> citaId = const Value.absent(),
                Value<int> herramientaId = const Value.absent(),
                Value<double?> horasUso = const Value.absent(),
              }) => CitaHerramientasCompanion(
                id: id,
                citaId: citaId,
                herramientaId: herramientaId,
                horasUso: horasUso,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int citaId,
                required int herramientaId,
                Value<double?> horasUso = const Value.absent(),
              }) => CitaHerramientasCompanion.insert(
                id: id,
                citaId: citaId,
                herramientaId: herramientaId,
                horasUso: horasUso,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CitaHerramientasTable, CitaHerramienta>(table),
                  $$CitaHerramientasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({citaId = false, herramientaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (citaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.citaId,
                        referencedTable: $$CitaHerramientasTableReferences
                            ._citaIdTable(db),
                        referencedColumn: $$CitaHerramientasTableReferences
                            ._citaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (herramientaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.herramientaId,
                        referencedTable: $$CitaHerramientasTableReferences
                            ._herramientaIdTable(db),
                        referencedColumn: $$CitaHerramientasTableReferences
                            ._herramientaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CitaHerramientasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CitaHerramientasTable,
      CitaHerramienta,
      $$CitaHerramientasTableFilterComposer,
      $$CitaHerramientasTableOrderingComposer,
      $$CitaHerramientasTableAnnotationComposer,
      $$CitaHerramientasTableCreateCompanionBuilder,
      $$CitaHerramientasTableUpdateCompanionBuilder,
      (CitaHerramienta, $$CitaHerramientasTableReferences),
      CitaHerramienta,
      PrefetchHooks Function({bool citaId, bool herramientaId})
    >;
typedef $$ClienteTareasRutinariasTableCreateCompanionBuilder =
    ClienteTareasRutinariasCompanion Function({
      Value<int> id,
      required int clienteId,
      required int tareaId,
      Value<int?> frecuenciaDias,
      Value<int?> duracionMin,
      Value<double?> precioAcordado,
    });
typedef $$ClienteTareasRutinariasTableUpdateCompanionBuilder =
    ClienteTareasRutinariasCompanion Function({
      Value<int> id,
      Value<int> clienteId,
      Value<int> tareaId,
      Value<int?> frecuenciaDias,
      Value<int?> duracionMin,
      Value<double?> precioAcordado,
    });

final class $$ClienteTareasRutinariasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClienteTareasRutinariasTable,
          ClienteTareasRutinaria
        > {
  $$ClienteTareasRutinariasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientesTable _clienteIdTable(_$AppDatabase db) => db.clientes
      .createAlias('cliente_tareas_rutinarias__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TareasCatalogoTable _tareaIdTable(_$AppDatabase db) => db
      .tareasCatalogo
      .createAlias('cliente_tareas_rutinarias__tarea_id__tareas_catalogo__id');

  $$TareasCatalogoTableProcessedTableManager get tareaId {
    final $_column = $_itemColumn<int>('tarea_id')!;

    final manager = $$TareasCatalogoTableTableManager(
      $_db,
      $_db.tareasCatalogo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tareaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClienteTareasRutinariasTableFilterComposer
    extends Composer<_$AppDatabase, $ClienteTareasRutinariasTable> {
  $$ClienteTareasRutinariasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frecuenciaDias => $composableBuilder(
    column: $table.frecuenciaDias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioAcordado => $composableBuilder(
    column: $table.precioAcordado,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableFilterComposer get tareaId {
    final $$TareasCatalogoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableFilterComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClienteTareasRutinariasTableOrderingComposer
    extends Composer<_$AppDatabase, $ClienteTareasRutinariasTable> {
  $$ClienteTareasRutinariasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frecuenciaDias => $composableBuilder(
    column: $table.frecuenciaDias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioAcordado => $composableBuilder(
    column: $table.precioAcordado,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableOrderingComposer get tareaId {
    final $$TareasCatalogoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableOrderingComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClienteTareasRutinariasTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClienteTareasRutinariasTable> {
  $$ClienteTareasRutinariasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get frecuenciaDias => $composableBuilder(
    column: $table.frecuenciaDias,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duracionMin => $composableBuilder(
    column: $table.duracionMin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioAcordado => $composableBuilder(
    column: $table.precioAcordado,
    builder: (column) => column,
  );

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TareasCatalogoTableAnnotationComposer get tareaId {
    final $$TareasCatalogoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableAnnotationComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClienteTareasRutinariasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClienteTareasRutinariasTable,
          ClienteTareasRutinaria,
          $$ClienteTareasRutinariasTableFilterComposer,
          $$ClienteTareasRutinariasTableOrderingComposer,
          $$ClienteTareasRutinariasTableAnnotationComposer,
          $$ClienteTareasRutinariasTableCreateCompanionBuilder,
          $$ClienteTareasRutinariasTableUpdateCompanionBuilder,
          (ClienteTareasRutinaria, $$ClienteTareasRutinariasTableReferences),
          ClienteTareasRutinaria,
          PrefetchHooks Function({bool clienteId, bool tareaId})
        > {
  $$ClienteTareasRutinariasTableTableManager(
    _$AppDatabase db,
    $ClienteTareasRutinariasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClienteTareasRutinariasTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ClienteTareasRutinariasTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ClienteTareasRutinariasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<int> tareaId = const Value.absent(),
                Value<int?> frecuenciaDias = const Value.absent(),
                Value<int?> duracionMin = const Value.absent(),
                Value<double?> precioAcordado = const Value.absent(),
              }) => ClienteTareasRutinariasCompanion(
                id: id,
                clienteId: clienteId,
                tareaId: tareaId,
                frecuenciaDias: frecuenciaDias,
                duracionMin: duracionMin,
                precioAcordado: precioAcordado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clienteId,
                required int tareaId,
                Value<int?> frecuenciaDias = const Value.absent(),
                Value<int?> duracionMin = const Value.absent(),
                Value<double?> precioAcordado = const Value.absent(),
              }) => ClienteTareasRutinariasCompanion.insert(
                id: id,
                clienteId: clienteId,
                tareaId: tareaId,
                frecuenciaDias: frecuenciaDias,
                duracionMin: duracionMin,
                precioAcordado: precioAcordado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ClienteTareasRutinariasTable,
                    ClienteTareasRutinaria
                  >(table),
                  $$ClienteTareasRutinariasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({clienteId = false, tareaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (clienteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.clienteId,
                        referencedTable:
                            $$ClienteTareasRutinariasTableReferences
                                ._clienteIdTable(db),
                        referencedColumn:
                            $$ClienteTareasRutinariasTableReferences
                                ._clienteIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (tareaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tareaId,
                        referencedTable:
                            $$ClienteTareasRutinariasTableReferences
                                ._tareaIdTable(db),
                        referencedColumn:
                            $$ClienteTareasRutinariasTableReferences
                                ._tareaIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ClienteTareasRutinariasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClienteTareasRutinariasTable,
      ClienteTareasRutinaria,
      $$ClienteTareasRutinariasTableFilterComposer,
      $$ClienteTareasRutinariasTableOrderingComposer,
      $$ClienteTareasRutinariasTableAnnotationComposer,
      $$ClienteTareasRutinariasTableCreateCompanionBuilder,
      $$ClienteTareasRutinariasTableUpdateCompanionBuilder,
      (ClienteTareasRutinaria, $$ClienteTareasRutinariasTableReferences),
      ClienteTareasRutinaria,
      PrefetchHooks Function({bool clienteId, bool tareaId})
    >;
typedef $$TareaHerramientasTableCreateCompanionBuilder =
    TareaHerramientasCompanion Function({
      required int tareaId,
      required int herramientaId,
      Value<int> rowid,
    });
typedef $$TareaHerramientasTableUpdateCompanionBuilder =
    TareaHerramientasCompanion Function({
      Value<int> tareaId,
      Value<int> herramientaId,
      Value<int> rowid,
    });

final class $$TareaHerramientasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TareaHerramientasTable,
          TareaHerramienta
        > {
  $$TareaHerramientasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TareasCatalogoTable _tareaIdTable(_$AppDatabase db) => db
      .tareasCatalogo
      .createAlias('tarea_herramientas__tarea_id__tareas_catalogo__id');

  $$TareasCatalogoTableProcessedTableManager get tareaId {
    final $_column = $_itemColumn<int>('tarea_id')!;

    final manager = $$TareasCatalogoTableTableManager(
      $_db,
      $_db.tareasCatalogo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tareaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HerramientasTable _herramientaIdTable(_$AppDatabase db) => db
      .herramientas
      .createAlias('tarea_herramientas__herramienta_id__herramientas__id');

  $$HerramientasTableProcessedTableManager get herramientaId {
    final $_column = $_itemColumn<int>('herramienta_id')!;

    final manager = $$HerramientasTableTableManager(
      $_db,
      $_db.herramientas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_herramientaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TareaHerramientasTableFilterComposer
    extends Composer<_$AppDatabase, $TareaHerramientasTable> {
  $$TareaHerramientasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TareasCatalogoTableFilterComposer get tareaId {
    final $$TareasCatalogoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableFilterComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableFilterComposer get herramientaId {
    final $$HerramientasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableFilterComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TareaHerramientasTableOrderingComposer
    extends Composer<_$AppDatabase, $TareaHerramientasTable> {
  $$TareaHerramientasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TareasCatalogoTableOrderingComposer get tareaId {
    final $$TareasCatalogoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableOrderingComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableOrderingComposer get herramientaId {
    final $$HerramientasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableOrderingComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TareaHerramientasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TareaHerramientasTable> {
  $$TareaHerramientasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TareasCatalogoTableAnnotationComposer get tareaId {
    final $$TareasCatalogoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasCatalogoTableAnnotationComposer(
            $db: $db,
            $table: $db.tareasCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HerramientasTableAnnotationComposer get herramientaId {
    final $$HerramientasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.herramientaId,
      referencedTable: $db.herramientas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HerramientasTableAnnotationComposer(
            $db: $db,
            $table: $db.herramientas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TareaHerramientasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TareaHerramientasTable,
          TareaHerramienta,
          $$TareaHerramientasTableFilterComposer,
          $$TareaHerramientasTableOrderingComposer,
          $$TareaHerramientasTableAnnotationComposer,
          $$TareaHerramientasTableCreateCompanionBuilder,
          $$TareaHerramientasTableUpdateCompanionBuilder,
          (TareaHerramienta, $$TareaHerramientasTableReferences),
          TareaHerramienta,
          PrefetchHooks Function({bool tareaId, bool herramientaId})
        > {
  $$TareaHerramientasTableTableManager(
    _$AppDatabase db,
    $TareaHerramientasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TareaHerramientasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TareaHerramientasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TareaHerramientasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> tareaId = const Value.absent(),
                Value<int> herramientaId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TareaHerramientasCompanion(
                tareaId: tareaId,
                herramientaId: herramientaId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int tareaId,
                required int herramientaId,
                Value<int> rowid = const Value.absent(),
              }) => TareaHerramientasCompanion.insert(
                tareaId: tareaId,
                herramientaId: herramientaId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TareaHerramientasTable, TareaHerramienta>(table),
                  $$TareaHerramientasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tareaId = false, herramientaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (tareaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tareaId,
                        referencedTable: $$TareaHerramientasTableReferences
                            ._tareaIdTable(db),
                        referencedColumn: $$TareaHerramientasTableReferences
                            ._tareaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (herramientaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.herramientaId,
                        referencedTable: $$TareaHerramientasTableReferences
                            ._herramientaIdTable(db),
                        referencedColumn: $$TareaHerramientasTableReferences
                            ._herramientaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TareaHerramientasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TareaHerramientasTable,
      TareaHerramienta,
      $$TareaHerramientasTableFilterComposer,
      $$TareaHerramientasTableOrderingComposer,
      $$TareaHerramientasTableAnnotationComposer,
      $$TareaHerramientasTableCreateCompanionBuilder,
      $$TareaHerramientasTableUpdateCompanionBuilder,
      (TareaHerramienta, $$TareaHerramientasTableReferences),
      TareaHerramienta,
      PrefetchHooks Function({bool tareaId, bool herramientaId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db, _db.clientes);
  $$TareasCatalogoTableTableManager get tareasCatalogo =>
      $$TareasCatalogoTableTableManager(_db, _db.tareasCatalogo);
  $$HerramientasTableTableManager get herramientas =>
      $$HerramientasTableTableManager(_db, _db.herramientas);
  $$AyudantesTableTableManager get ayudantes =>
      $$AyudantesTableTableManager(_db, _db.ayudantes);
  $$CitasTableTableManager get citas =>
      $$CitasTableTableManager(_db, _db.citas);
  $$GastosTableTableManager get gastos =>
      $$GastosTableTableManager(_db, _db.gastos);
  $$CitaTareasTableTableManager get citaTareas =>
      $$CitaTareasTableTableManager(_db, _db.citaTareas);
  $$CitaAyudantesTableTableManager get citaAyudantes =>
      $$CitaAyudantesTableTableManager(_db, _db.citaAyudantes);
  $$CitaHerramientasTableTableManager get citaHerramientas =>
      $$CitaHerramientasTableTableManager(_db, _db.citaHerramientas);
  $$ClienteTareasRutinariasTableTableManager get clienteTareasRutinarias =>
      $$ClienteTareasRutinariasTableTableManager(
        _db,
        _db.clienteTareasRutinarias,
      );
  $$TareaHerramientasTableTableManager get tareaHerramientas =>
      $$TareaHerramientasTableTableManager(_db, _db.tareaHerramientas);
}
