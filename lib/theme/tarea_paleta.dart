import 'package:material_ui/material_ui.dart';

class TareaPaleta {
  final String nombre;
  final int codigo;
  final Color fondo;

  const TareaPaleta({
    required this.nombre,
    required this.codigo,
    required this.fondo,
  });

  Color get acento => Color(codigo);

  Color get textoAcento {
    final l = acento.computeLuminance();
    final factor = l > 0.38 ? 0.40 : (l > 0.25 ? 0.28 : 0.14);
    return Color.lerp(acento, Colors.black, factor)!;
  }

  static const verde = TareaPaleta(
    nombre: 'Verde',
    codigo: 0xFF398653,
    fondo: Color(0xFFE5F3E8),
  );
  static const marron = TareaPaleta(
    nombre: 'Marrón',
    codigo: 0xFF8B5E3C,
    fondo: Color(0xFFEFE6DC),
  );
  static const naranja = TareaPaleta(
    nombre: 'Naranja',
    codigo: 0xFFE07A22,
    fondo: Color(0xFFFFE4C4),
  );
  static const turquesa = TareaPaleta(
    nombre: 'Turquesa',
    codigo: 0xFF1F8A8C,
    fondo: Color(0xFFDEF4F3),
  );
  static const rojo = TareaPaleta(
    nombre: 'Rojo',
    codigo: 0xFFD6384B,
    fondo: Color(0xFFFADCE0),
  );
  static const pizarra = TareaPaleta(
    nombre: 'Pizarra',
    codigo: 0xFF5C6B73,
    fondo: Color(0xFFEBEEF0),
  );
  static const morado = TareaPaleta(
    nombre: 'Morado',
    codigo: 0xFF7B5EA7,
    fondo: Color(0xFFEFEAF7),
  );
  static const azul = TareaPaleta(
    nombre: 'Azul',
    codigo: 0xFF347FAE,
    fondo: Color(0xFFE5F0F8),
  );

  static const opciones = <TareaPaleta>[
    verde,
    marron,
    naranja,
    turquesa,
    rojo,
    pizarra,
    morado,
    azul,
  ];

  static const codigos = <int>[
    0xFF398653,
    0xFF8B5E3C,
    0xFFE07A22,
    0xFF1F8A8C,
    0xFFD6384B,
    0xFF5C6B73,
    0xFF7B5EA7,
    0xFF347FAE,
  ];

  static const _porCodigo = <int, TareaPaleta>{
    // Paleta actual
    0xFF398653: verde,
    0xFF8B5E3C: marron,
    0xFFE07A22: naranja,
    0xFF1F8A8C: turquesa,
    0xFFD6384B: rojo,
    0xFF5C6B73: pizarra,
    0xFF7B5EA7: morado,
    0xFF347FAE: azul,
    // Compatibilidad con colores anteriores y default de Drift
    0xFF2FB372: verde,
    0xFF2E7D32: verde,
    0xFF689F38: verde,
    0xFF6D4C41: marron,
    0xFFB66B51: marron,
    0xFFEF6C00: naranja,
    0xFFD99429: naranja,
    0xFFCBB22B: turquesa,
    0xFFC84B55: rojo,
    0xFFB94D88: rojo,
    0xFF6A1B9A: morado,
    0xFF0277BD: azul,
  };

  static TareaPaleta resolver(int colorInt) {
    final predefinida = _porCodigo[colorInt];
    if (predefinida != null) return predefinida;

    final base = Color(colorInt);
    return TareaPaleta(
      nombre: 'Personalizado',
      codigo: colorInt,
      fondo: Color.lerp(base, Colors.white, 0.88)!,
    );
  }
}