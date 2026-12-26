import 'package:brote/models/models.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/widgets/common/herramienta_form_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MaquinaCard extends StatelessWidget {
  final ModelHerramienta maquina;

  const MaquinaCard({super.key, required this.maquina});

  @override
  Widget build(BuildContext context) {
    final intervalo = maquina.intervaloHoras ?? 0;
    final progreso = intervalo > 0
        ? (maquina.horasDesdeRevision / intervalo).clamp(0.0, 1.0)
        : 0.0;

    Color estadoColor = Colors.green;
    if (intervalo > 0 && maquina.horasDesdeRevision >= intervalo) {
      estadoColor = Colors.red;
    } else if (intervalo > 0 && maquina.horasDesdeRevision >= intervalo * 0.85) {
      estadoColor = Colors.orange;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => mostrarDialogoHerramienta(context, herramienta: maquina),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.circle, size: 12, color: estadoColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      maquina.nombre,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  if (intervalo > 0)
                    Text(
                      '${maquina.horasDesdeRevision.toStringAsFixed(1)} / $intervalo h',
                      style: TextStyle(
                        color: estadoColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
              if (intervalo > 0) ...[
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progreso,
                  color: estadoColor,
                  backgroundColor: estadoColor.withValues(alpha: 0.15),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                '${maquina.notasTecnicas != null ? '${maquina.notasTecnicas} · ' : ''}'
                'Total: ${maquina.horasTotales.toStringAsFixed(1)} h',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (intervalo > 0 && maquina.horasDesdeRevision >= intervalo * 0.85)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Provider.of<HerramientasProvider>(
                          context,
                          listen: false,
                        ).marcarRevisionHecha(maquina.id);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: estadoColor,
                        side: BorderSide(color: estadoColor),
                      ),
                      icon: const Icon(Icons.build_outlined, size: 16),
                      label: const Text('Registrar revisión'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}