import 'package:brote/models/tarea_con_herramientas.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/screens/tarea_form_screen.dart';
import 'package:brote/widgets/tareas/tarea_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TareasScreen extends StatelessWidget {
  const TareasScreen({super.key});

  void _abrirFormulario(BuildContext context, [TareaConHerramientas? tarea]) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TareaFormScreen(tareaExistente: tarea),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<TareasProvider, HerramientasProvider>(
        builder: (context, tareasProv, herrProv, _) {
          final tareas = tareasProv.tareas;

          if (tareas.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🌿', style: TextStyle(fontSize: 48)),
                    const SizedBox(height: 12),
                    Text(
                      'Tu catálogo está vacío',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Crea tus servicios habituales para agendarlos más rápido.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            );
          }

          final mapaHerramientas = {
            for (final h in herrProv.herramientas) h.id: h.nombre,
          };

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            itemCount: tareas.length,
            itemBuilder: (context, index) {
              final item = tareas[index];
              final nombresHerramientas = item.herramientaIds
                  .map((id) => mapaHerramientas[id])
                  .whereType<String>()
                  .toList();

              return TareaCard(
                item: item,
                nombresHerramientas: nombresHerramientas,
                onTap: () => _abrirFormulario(context, item),
              );
            },
          );
        },
      ),
    );
  }
}