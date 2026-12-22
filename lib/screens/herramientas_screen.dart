import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/widgets/common/herramienta_form_dialog.dart';

class HerramientasScreen extends StatelessWidget {
  const HerramientasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Herramientas y Máquinas'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => mostrarDialogoHerramienta(context),
        icon: const Icon(Icons.add),
        label: const Text('Nueva'),
      ),
      body: Consumer<HerramientasProvider>(
        builder: (context, provider, _) {
          if (provider.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          final maquinas = provider.maquinasConMantenimiento;
          final manuales = provider.herramientasManuales;

          if (maquinas.isEmpty && manuales.isEmpty) {
            return const Center(
              child: Text(
                'Aún no hay herramientas.\nPulsa "+ Nueva" para añadir la primera.',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
            children: [
              if (maquinas.isNotEmpty) ...[
                Text(
                  'MÁQUINAS CON MANTENIMIENTO (${maquinas.length})',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                ...maquinas.map((m) => _MaquinaCard(maquina: m)),
                const SizedBox(height: 20),
              ],
              if (manuales.isNotEmpty) ...[
                Text(
                  'HERRAMIENTAS MANUALES Y EQUIPO (${manuales.length})',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: manuales.map((h) {
                    return ActionChip(
                      label: Text(h.nombre),
                      onPressed: () => mostrarDialogoHerramienta(
                        context,
                        herramienta: h,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _MaquinaCard extends StatelessWidget {
  final Herramienta maquina;

  const _MaquinaCard({required this.maquina});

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
                        context
                            .read<HerramientasProvider>()
                            .marcarRevisionHecha(maquina.id);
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