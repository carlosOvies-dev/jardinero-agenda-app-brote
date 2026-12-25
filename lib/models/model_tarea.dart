import 'package:brote/data/enums.dart';

class ModelTarea {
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
  final List<int> herramientaIds;

  const ModelTarea({
    required this.id,
    required this.nombre,
    this.icono = '🌿',
    this.color = 0xFF2FB372,
    this.tipoCobro = TipoCobro.horas,
    this.tarifaDefecto,
    this.duracionMin = 60,
    this.llevarRestos = false,
    this.precioRestos,
    this.precioTotalDefecto,
    this.activo = true,
    this.herramientaIds = const [],
  });

  factory ModelTarea.empty() {
    return const ModelTarea(
      id: 0,
      nombre: '',
    );
  }

  factory ModelTarea.fromMap(Map<String, dynamic> map) {
    final tipoNombre = map['tipoCobro'] as String?;
    final tipoCobro = TipoCobro.values.firstWhere(
      (e) => e.name == tipoNombre,
      orElse: () => TipoCobro.horas,
    );

    return ModelTarea(
      id: map['id'] as int? ?? 0,
      nombre: map['nombre'] as String? ?? '',
      icono: map['icono'] as String? ?? '🌿',
      color: map['color'] as int? ?? 0xFF2FB372,
      tipoCobro: tipoCobro,
      tarifaDefecto: (map['tarifaDefecto'] as num?)?.toDouble(),
      duracionMin: map['duracionMin'] as int? ?? 60,
      llevarRestos: map['llevarRestos'] as bool? ?? false,
      precioRestos: (map['precioRestos'] as num?)?.toDouble(),
      precioTotalDefecto: (map['precioTotalDefecto'] as num?)?.toDouble(),
      activo: map['activo'] as bool? ?? true,
      herramientaIds: List<int>.from(map['herramientaIds'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'icono': icono,
      'color': color,
      'tipoCobro': tipoCobro.name,
      'tarifaDefecto': tarifaDefecto,
      'duracionMin': duracionMin,
      'llevarRestos': llevarRestos,
      'precioRestos': precioRestos,
      'precioTotalDefecto': precioTotalDefecto,
      'activo': activo,
      'herramientaIds': herramientaIds,
    };
  }

  ModelTarea copyWith({
    int? id,
    String? nombre,
    String? icono,
    int? color,
    TipoCobro? tipoCobro,
    double? tarifaDefecto,
    int? duracionMin,
    bool? llevarRestos,
    double? precioRestos,
    double? precioTotalDefecto,
    bool? activo,
    List<int>? herramientaIds,
  }) {
    return ModelTarea(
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
      herramientaIds: herramientaIds ?? this.herramientaIds,
    );
  }
}