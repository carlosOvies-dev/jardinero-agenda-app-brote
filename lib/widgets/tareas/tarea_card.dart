import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:material_ui/material_ui.dart';

class TareaCard extends StatelessWidget {
  final ModelTarea tarea;
  final List<String> nombresHerramientas;
  final VoidCallback onTap;

  const TareaCard({
    super.key,
    required this.tarea,
    required this.nombresHerramientas,
    required this.onTap,
  });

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
    final paleta = TareaPaleta.resolver(tarea.color);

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
                    color: AppColors.superficie.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: paleta.acento.withValues(alpha: 0.14),
                    ),
                  ),
                  child: Text(
                    tarea.icono,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tarea.nombre,
                        style: const TextStyle(
                          color: AppColors.textoPrincipal,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Text(
                            _formatearHoras(tarea.duracionMin),
                            style: const TextStyle(
                              color: AppColors.textoSecundario,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (tarea.llevarRestos) ...[
                            const Text(
                              ' · ',
                              style: TextStyle(
                                color: AppColors.textoSecundario,
                                fontSize: 13,
                              ),
                            ),
                            const Icon(
                              AppIcons.remolque,
                              size: 15,
                              color: AppColors.textoSecundario,
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'Restos',
                              style: TextStyle(
                                color: AppColors.textoSecundario,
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
                            color: AppColors.textoTerciario,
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
                    color: AppColors.superficie.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: paleta.acento.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Text(
                    _formatearPrecio(tarea.precioTotalDefecto),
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