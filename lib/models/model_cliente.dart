class ModelRutinaCliente {
  final int id;
  final int clienteId;
  final int tareaId;
  final int? frecuenciaDias;
  final int? duracionMin;
  final double? precioAcordado;

  const ModelRutinaCliente({
    this.id = 0,
    this.clienteId = 0,
    required this.tareaId,
    this.frecuenciaDias,
    this.duracionMin,
    this.precioAcordado,
  });

  factory ModelRutinaCliente.empty() {
    return const ModelRutinaCliente(
      tareaId: 0,
    );
  }

  factory ModelRutinaCliente.fromMap(Map<String, dynamic> map) {
    return ModelRutinaCliente(
      id: map['id'] as int? ?? 0,
      clienteId: map['clienteId'] as int? ?? 0,
      tareaId: map['tareaId'] as int? ?? 0,
      frecuenciaDias: map['frecuenciaDias'] as int?,
      duracionMin: map['duracionMin'] as int?,
      precioAcordado: (map['precioAcordado'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'clienteId': clienteId,
      'tareaId': tareaId,
      'frecuenciaDias': frecuenciaDias,
      'duracionMin': duracionMin,
      'precioAcordado': precioAcordado,
    };
  }

  ModelRutinaCliente copyWith({
    int? id,
    int? clienteId,
    int? tareaId,
    int? frecuenciaDias,
    int? duracionMin,
    double? precioAcordado,
  }) {
    return ModelRutinaCliente(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      tareaId: tareaId ?? this.tareaId,
      frecuenciaDias: frecuenciaDias ?? this.frecuenciaDias,
      duracionMin: duracionMin ?? this.duracionMin,
      precioAcordado: precioAcordado ?? this.precioAcordado,
    );
  }
}

class ModelCliente {
  final int id;
  final String nombre;
  final String? telefono;
  final String? direccion;
  final double? latitud;
  final double? longitud;
  final String? fotoCasaPath;
  final String? notas;
  final bool activo;
  final List<ModelRutinaCliente> rutinarias;

  const ModelCliente({
    required this.id,
    required this.nombre,
    this.telefono,
    this.direccion,
    this.latitud,
    this.longitud,
    this.fotoCasaPath,
    this.notas,
    this.activo = true,
    this.rutinarias = const [],
  });

  factory ModelCliente.empty() {
    return const ModelCliente(
      id: 0,
      nombre: '',
    );
  }

  factory ModelCliente.fromMap(Map<String, dynamic> map) {
    final listaRutinarias = (map['rutinarias'] as List? ?? const [])
        .map((e) => ModelRutinaCliente.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();

    return ModelCliente(
      id: map['id'] as int? ?? 0,
      nombre: map['nombre'] as String? ?? '',
      telefono: map['telefono'] as String?,
      direccion: map['direccion'] as String?,
      latitud: (map['latitud'] as num?)?.toDouble(),
      longitud: (map['longitud'] as num?)?.toDouble(),
      fotoCasaPath: map['fotoCasaPath'] as String?,
      notas: map['notas'] as String?,
      activo: map['activo'] as bool? ?? true,
      rutinarias: listaRutinarias,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'telefono': telefono,
      'direccion': direccion,
      'latitud': latitud,
      'longitud': longitud,
      'fotoCasaPath': fotoCasaPath,
      'notas': notas,
      'activo': activo,
      'rutinarias': rutinarias.map((r) => r.toMap()).toList(),
    };
  }

  ModelCliente copyWith({
    int? id,
    String? nombre,
    String? telefono,
    String? direccion,
    double? latitud,
    double? longitud,
    String? fotoCasaPath,
    String? notas,
    bool? activo,
    List<ModelRutinaCliente>? rutinarias,
  }) {
    return ModelCliente(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      telefono: telefono ?? this.telefono,
      direccion: direccion ?? this.direccion,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
      fotoCasaPath: fotoCasaPath ?? this.fotoCasaPath,
      notas: notas ?? this.notas,
      activo: activo ?? this.activo,
      rutinarias: rutinarias ?? this.rutinarias,
    );
  }
}