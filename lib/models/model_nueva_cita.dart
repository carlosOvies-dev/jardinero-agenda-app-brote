class ModelCitaTareaInput {
  final int tareaId;
  final String nombreGuardado;
  final double? precioGuardado;

  const ModelCitaTareaInput({
    required this.tareaId,
    required this.nombreGuardado,
    this.precioGuardado,
  });

  factory ModelCitaTareaInput.empty() {
    return const ModelCitaTareaInput(
      tareaId: 0,
      nombreGuardado: '',
    );
  }

  factory ModelCitaTareaInput.fromMap(Map<String, dynamic> map) {
    return ModelCitaTareaInput(
      tareaId: map['tareaId'] as int? ?? 0,
      nombreGuardado: map['nombreGuardado'] as String? ?? '',
      precioGuardado: (map['precioGuardado'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tareaId': tareaId,
      'nombreGuardado': nombreGuardado,
      'precioGuardado': precioGuardado,
    };
  }

  ModelCitaTareaInput copyWith({
    int? tareaId,
    String? nombreGuardado,
    double? precioGuardado,
  }) {
    return ModelCitaTareaInput(
      tareaId: tareaId ?? this.tareaId,
      nombreGuardado: nombreGuardado ?? this.nombreGuardado,
      precioGuardado: precioGuardado ?? this.precioGuardado,
    );
  }
}

class ModelNuevaCita {
  final int clienteId;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final bool llevarRestos;
  final double? precioRestos;
  final double? importeFinal;
  final String? notas;
  final List<ModelCitaTareaInput> tareas;
  final List<int> herramientaIds;

  const ModelNuevaCita({
    required this.clienteId,
    required this.fechaInicio,
    required this.fechaFin,
    this.llevarRestos = false,
    this.precioRestos,
    this.importeFinal,
    this.notas,
    this.tareas = const [],
    this.herramientaIds = const [],
  });

  factory ModelNuevaCita.empty() {
    final ahora = DateTime.now();
    return ModelNuevaCita(
      clienteId: 0,
      fechaInicio: ahora,
      fechaFin: ahora.add(const Duration(hours: 1)),
    );
  }

  factory ModelNuevaCita.fromMap(Map<String, dynamic> map) {
    final ahora = DateTime.now();
    final listaTareas = (map['tareas'] as List? ?? const [])
        .map(
          (e) => ModelCitaTareaInput.fromMap(
            Map<String, dynamic>.from(e as Map),
          ),
        )
        .toList();

    return ModelNuevaCita(
      clienteId: map['clienteId'] as int? ?? 0,
      fechaInicio: map['fechaInicio'] != null
          ? DateTime.tryParse(map['fechaInicio'] as String) ?? ahora
          : ahora,
      fechaFin: map['fechaFin'] != null
          ? DateTime.tryParse(map['fechaFin'] as String) ??
              ahora.add(const Duration(hours: 1))
          : ahora.add(const Duration(hours: 1)),
      llevarRestos: map['llevarRestos'] as bool? ?? false,
      precioRestos: (map['precioRestos'] as num?)?.toDouble(),
      importeFinal: (map['importeFinal'] as num?)?.toDouble(),
      notas: map['notas'] as String?,
      tareas: listaTareas,
      herramientaIds:
          List<int>.from(map['herramientaIds'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'clienteId': clienteId,
      'fechaInicio': fechaInicio.toIso8601String(),
      'fechaFin': fechaFin.toIso8601String(),
      'llevarRestos': llevarRestos,
      'precioRestos': precioRestos,
      'importeFinal': importeFinal,
      'notas': notas,
      'tareas': tareas.map((t) => t.toMap()).toList(),
      'herramientaIds': herramientaIds,
    };
  }

  ModelNuevaCita copyWith({
    int? clienteId,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    bool? llevarRestos,
    double? precioRestos,
    double? importeFinal,
    String? notas,
    List<ModelCitaTareaInput>? tareas,
    List<int>? herramientaIds,
  }) {
    return ModelNuevaCita(
      clienteId: clienteId ?? this.clienteId,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      llevarRestos: llevarRestos ?? this.llevarRestos,
      precioRestos: precioRestos ?? this.precioRestos,
      importeFinal: importeFinal ?? this.importeFinal,
      notas: notas ?? this.notas,
      tareas: tareas ?? this.tareas,
      herramientaIds: herramientaIds ?? this.herramientaIds,
    );
  }
}