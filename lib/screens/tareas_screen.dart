import 'package:brote/core/routes.dart';
import 'package:brote/models/models.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/tareas/tarea_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TareasScreen extends StatelessWidget {
  const TareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _ListaTareas(),
    );
  }
}

class _ListaTareas extends StatelessWidget {
  const _ListaTareas();

  void _abrirFormulario(BuildContext context, [ModelTarea? tarea]) {
    Navigator.of(context).pushNamed(
      AppRoutes.tareaForm,
      arguments: tarea,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tareasProv = Provider.of<TareasProvider>(context);
    final herrProv = Provider.of<HerramientasProvider>(context);

    if (tareasProv.cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    final tareas = tareasProv.tareas;

    if (tareas.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                AppIcons.emojiTareaDefecto,
                style: TextStyle(fontSize: 48),
              ),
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
                style: TextStyle(color: AppColors.textoSecundario),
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
        final tarea = tareas[index];
        final nombresHerramientas = tarea.herramientaIds
            .map((id) => mapaHerramientas[id])
            .whereType<String>()
            .toList();

        return TareaCard(
          tarea: tarea,
          nombresHerramientas: nombresHerramientas,
          onTap: () => _abrirFormulario(context, tarea),
        );
      },
    );
  }
}