import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/widgets/common/herramienta_form_dialog.dart';
import 'package:brote/widgets/herramientas/maquina_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
      body: const _ListaHerramientas(),
    );
  }
}

class _ListaHerramientas extends StatelessWidget {
  const _ListaHerramientas();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HerramientasProvider>(context);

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
          ...maquinas.map((m) => MaquinaCard(maquina: m)),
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
  }
}