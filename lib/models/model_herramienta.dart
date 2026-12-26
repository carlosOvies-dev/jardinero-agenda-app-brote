class ModelHerramienta {
  final int id;
  final String nombre;
  final bool requiereMantenimiento;
  final double horasTotales;
  final double horasDesdeRevision;
  final int? intervaloHoras;
  final DateTime? ultimaRevision;
  final String? notasTecnicas;
  final bool activo;

  const ModelHerramienta({
    required this.id,
    required this.nombre,
    this.requiereMantenimiento = false,
    this.horasTotales = 0.0,
    this.horasDesdeRevision = 0.0,
    this.intervaloHoras,
    this.ultimaRevision,
    this.notasTecnicas,
    this.activo = true,
  });

  factory ModelHerramienta.empty() {
    return const ModelHerramienta(
      id: 0,
      nombre: '',
    );
  }

  factory ModelHerramienta.fromMap(Map<String, dynamic> map) {
    return ModelHerramienta(
      id: map['id'] as int? ?? 0,
      nombre: map['nombre'] as String? ?? '',
      requiereMantenimiento: map['requiereMantenimiento'] as bool? ?? false,
      horasTotales: (map['horasTotales'] as num?)?.toDouble() ?? 0.0,
      horasDesdeRevision: (map['horasDesdeRevision'] as num?)?.toDouble() ?? 0.0,
      intervaloHoras: map['intervaloHoras'] as int?,
      ultimaRevision: map['ultimaRevision'] != null
          ? DateTime.tryParse(map['ultimaRevision'] as String)
          : null,
      notasTecnicas: map['notasTecnicas'] as String?,
      activo: map['activo'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'requiereMantenimiento': requiereMantenimiento,
      'horasTotales': horasTotales,
      'horasDesdeRevision': horasDesdeRevision,
      'intervaloHoras': intervaloHoras,
      'ultimaRevision': ultimaRevision?.toIso8601String(),
      'notasTecnicas': notasTecnicas,
      'activo': activo,
    };
  }

  ModelHerramienta copyWith({
    int? id,
    String? nombre,
    bool? requiereMantenimiento,
    double? horasTotales,
    double? horasDesdeRevision,
    int? intervaloHoras,
    DateTime? ultimaRevision,
    String? notasTecnicas,
    bool? activo,
  }) {
    return ModelHerramienta(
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
}