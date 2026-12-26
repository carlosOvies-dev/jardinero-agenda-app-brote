import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class CitaHerramientasSection extends StatelessWidget {
  static final _soloDecimales =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));
  static const _preciosRapidosRestos = [15, 20, 30];

  final List<ModelHerramienta> herramientas;
  final Set<int> herramientaIdsSeleccionadas;
  final bool llevarRestos;
  final TextEditingController precioRestosCtrl;
  final ValueChanged<int> onToggleHerramienta;
  final ValueChanged<bool> onLlevarRestosChanged;
  final VoidCallback onPrecioRestosChanged;

  const CitaHerramientasSection({
    super.key,
    required this.herramientas,
    required this.herramientaIdsSeleccionadas,
    required this.llevarRestos,
    required this.precioRestosCtrl,
    required this.onToggleHerramienta,
    required this.onLlevarRestosChanged,
    required this.onPrecioRestosChanged,
  });

  Future<void> _abrirSelectorHerramientas(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Herramientas para esta visita',
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  if (herramientas.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No hay herramientas registradas todavía.',
                        style: TextStyle(color: AppColors.textoSecundario),
                      ),
                    )
                  else
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(ctx).size.height * 0.5,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: herramientas.length,
                        itemBuilder: (_, i) {
                          final h = herramientas[i];
                          final activa =
                              herramientaIdsSeleccionadas.contains(h.id);
                          return CheckboxListTile(
                            value: activa,
                            title: Text(h.nombre),
                            controlAffinity: ListTileControlAffinity.leading,
                            onChanged: (_) {
                              onToggleHerramienta(h.id);
                              setModalState(() {});
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final seleccionadas = herramientas
        .where((h) => herramientaIdsSeleccionadas.contains(h.id))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('3. HERRAMIENTAS Y RESTOS', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        if (seleccionadas.isEmpty)
          Text(
            'Sin herramientas seleccionadas',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textoSecundario,
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: seleccionadas.map((h) {
              return InputChip(
                label: Text(h.nombre),
                onDeleted: () => onToggleHerramienta(h.id),
              );
            }).toList(),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _abrirSelectorHerramientas(context),
          icon: const Icon(AppIcons.mantenimiento, size: 18),
          label: const Text('Editar herramientas'),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          secondary: const Icon(AppIcons.remolque),
          title: const Text('Llevar restos / remolque'),
          value: llevarRestos,
          onChanged: onLlevarRestosChanged,
        ),
        if (llevarRestos) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  children: _preciosRapidosRestos.map((valor) {
                    return ActionChip(
                      label: Text('+$valor €'),
                      onPressed: () {
                        precioRestosCtrl.text = '$valor';
                        onPrecioRestosChanged();
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 96,
                child: TextField(
                  controller: precioRestosCtrl,
                  textAlign: TextAlign.end,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [_soloDecimales],
                  onChanged: (_) => onPrecioRestosChanged(),
                  decoration: const InputDecoration(
                    labelText: 'Restos',
                    suffixText: '€',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}