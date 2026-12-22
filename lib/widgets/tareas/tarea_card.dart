import 'package:brote/models/tarea_con_herramientas.dart';
import 'package:material_ui/material_ui.dart';

class _PaletaTarea {
  final Color fondo;
  final Color acento;

  const _PaletaTarea({
    required this.fondo,
    required this.acento,
  });

  Color get textoAcento {
    final factor = acento.computeLuminance() > 0.25 ? 0.28 : 0.14;
    return Color.lerp(acento, Colors.black, factor)!;
  }
}

class TareaCard extends StatelessWidget {
  final TareaConHerramientas item;
  final List<String> nombresHerramientas;
  final VoidCallback onTap;

  const TareaCard({
    super.key,
    required this.item,
    required this.nombresHerramientas,
    required this.onTap,
  });

  static const _paletasPorColor = <int, _PaletaTarea>{
    // Verde: jardinería, césped y mantenimiento
    0xFF2E7D32: _PaletaTarea(fondo: Color(0xFFE5F3E8), acento: Color(0xFF398653)),
    0xFF398653: _PaletaTarea(fondo: Color(0xFFE5F3E8), acento: Color(0xFF398653)),
    // Terracota: podas y trabajos de árboles
    0xFF6D4C41: _PaletaTarea(fondo: Color(0xFFF7EAE5), acento: Color(0xFFB66B51)),
    0xFFB66B51: _PaletaTarea(fondo: Color(0xFFF7EAE5), acento: Color(0xFFB66B51)),
    // Naranja: tala y trabajos más pesados
    0xFFEF6C00: _PaletaTarea(fondo: Color(0xFFFFF1DA), acento: Color(0xFFD99429)),
    0xFFD99429: _PaletaTarea(fondo: Color(0xFFFFF1DA), acento: Color(0xFFD99429)),
    // Azul: maquinaria y trabajos especializados
    0xFF0277BD: _PaletaTarea(fondo: Color(0xFFE5F0F8), acento: Color(0xFF347FAE)),
    0xFF347FAE: _PaletaTarea(fondo: Color(0xFFE5F0F8), acento: Color(0xFF347FAE)),
  };

  _PaletaTarea _resolverPaleta(int colorInt) {
    final predefinida = _paletasPorColor[colorInt];
    if (predefinida != null) return predefinida;

    final base = Color(colorInt);
    return _PaletaTarea(
      fondo: Color.lerp(base, Colors.white, 0.88)!,
      acento: base,
    );
  }

  String _formatearHoras(int minutos) {
    final horas = minutos / 60;
    final texto = horas % 1 == 0
        ? horas.toStringAsFixed(0)
        : horas.toStringAsFixed(1);
    return '$texto h';
  }

  String _formatearPrecio(double? precio) {
    if (precio == null) return '—';
    final texto = precio % 1 == 0
        ? precio.toStringAsFixed(0)
        : precio.toStringAsFixed(2);
    return '$texto €';
  }

  @override
  Widget build(BuildContext context) {
    final t = item.tarea;
    final paleta = _resolverPaleta(t.color);

    const colorTitulo = Color(0xFF1F2421);
    const colorSubtitulo = Color(0xFF4A524D);
    const colorSecundario = Color(0xFF666E69);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: paleta.fondo,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: paleta.acento.withValues(alpha: 0.24),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: paleta.acento.withValues(alpha: 0.12),
          highlightColor: paleta.acento.withValues(alpha: 0.05),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: paleta.acento.withValues(alpha: 0.14),
                    ),
                  ),
                  child: Text(
                    t.icono,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.nombre,
                        style: const TextStyle(
                          color: colorTitulo,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Text(
                            _formatearHoras(t.duracionMin),
                            style: const TextStyle(
                              color: colorSubtitulo,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (t.llevarRestos) ...[
                            const Text(
                              ' · ',
                              style: TextStyle(
                                color: colorSubtitulo,
                                fontSize: 13,
                              ),
                            ),
                            const Icon(
                              Icons.local_shipping_outlined,
                              size: 15,
                              color: colorSubtitulo,
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'Restos',
                              style: TextStyle(
                                color: colorSubtitulo,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (nombresHerramientas.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          nombresHerramientas.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: colorSecundario,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: paleta.acento.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Text(
                    _formatearPrecio(t.precioTotalDefecto),
                    style: TextStyle(
                      color: paleta.textoAcento,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}