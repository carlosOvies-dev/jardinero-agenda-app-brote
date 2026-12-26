import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/common/herramienta_form_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TareaHerramientasSection extends StatelessWidget {
  final Set<int> seleccionadas;
  final ValueChanged<Set<int>> onSelectionChanged;

  const TareaHerramientasSection({
    super.key,
    required this.seleccionadas,
    required this.onSelectionChanged,
  });

  void _abrirSelector(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _SelectorHerramientasSheet(
        seleccionInicial: seleccionadas,
        onSelectionChanged: onSelectionChanged,
      ),
    );
  }

  void _quitarHerramienta(int id) {
    final nueva = Set<int>.from(seleccionadas)..remove(id);
    onSelectionChanged(nueva);
  }

  @override
  Widget build(BuildContext context) {
    final herramientas = Provider.of<HerramientasProvider>(context).herramientas;
    final mapaHerramientas = {for (final h in herramientas) h.id: h.nombre};
    final seleccionadasVisibles =
        seleccionadas.where(mapaHerramientas.containsKey).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                seleccionadasVisibles.isEmpty
                    ? '4. HERRAMIENTAS'
                    : '4. HERRAMIENTAS (${seleccionadasVisibles.length})',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            TextButton.icon(
              onPressed: () => _abrirSelector(context),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Añadir'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (seleccionadasVisibles.isEmpty)
          Text(
            'Sin herramientas asignadas. Escribe el nombre arriba para '
            'sugerirlas automáticamente o pulsa "Añadir".',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textoSecundario,
                ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: seleccionadasVisibles.map((id) {
              return InputChip(
                label: Text(mapaHerramientas[id]!),
                onDeleted: () => _quitarHerramienta(id),
              );
            }).toList(),
          ),
      ],
    );
  }
}

class _SelectorHerramientasSheet extends StatefulWidget {
  final Set<int> seleccionInicial;
  final ValueChanged<Set<int>> onSelectionChanged;

  const _SelectorHerramientasSheet({
    required this.seleccionInicial,
    required this.onSelectionChanged,
  });

  @override
  State<_SelectorHerramientasSheet> createState() =>
      _SelectorHerramientasSheetState();
}

class _SelectorHerramientasSheetState
    extends State<_SelectorHerramientasSheet> {
  final _busquedaCtrl = TextEditingController();
  late Set<int> _seleccion;
  String _filtro = '';

  @override
  void initState() {
    super.initState();
    _seleccion = Set<int>.from(widget.seleccionInicial);
  }

  @override
  void dispose() {
    _busquedaCtrl.dispose();
    super.dispose();
  }

  void _alternar(int id, bool? checked) {
    setState(() {
      if (checked ?? false) {
        _seleccion.add(id);
      } else {
        _seleccion.remove(id);
      }
    });
    widget.onSelectionChanged(Set<int>.from(_seleccion));
  }

  Future<void> _crearNuevaHerramienta() async {
    final provider = Provider.of<HerramientasProvider>(context, listen: false);
    final idsAntes = provider.herramientas.map((h) => h.id).toSet();

    await mostrarDialogoHerramienta(context);
    if (!mounted) return;

    final nuevosIds = provider.herramientas
        .map((h) => h.id)
        .where((id) => !idsAntes.contains(id));

    if (nuevosIds.isNotEmpty) {
      setState(() {
        _seleccion.addAll(nuevosIds);
        _busquedaCtrl.clear();
        _filtro = '';
      });
      widget.onSelectionChanged(Set<int>.from(_seleccion));
    }
  }

  @override
  Widget build(BuildContext context) {
    final herramientas = Provider.of<HerramientasProvider>(context).herramientas;
    final filtradas = herramientas.where((h) {
      if (_filtro.isEmpty) return true;
      return h.nombre.toLowerCase().contains(_filtro);
    }).toList();

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final maxHeight = (MediaQuery.of(context).size.height - bottomInset) * 0.78;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Seleccionar herramientas',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _crearNuevaHerramienta,
                    icon: const Icon(Icons.add),
                    label: const Text('Nueva'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _busquedaCtrl,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Buscar herramienta...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _filtro.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _busquedaCtrl.clear();
                            setState(() => _filtro = '');
                          },
                        ),
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) {
                  setState(() => _filtro = v.trim().toLowerCase());
                },
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: filtradas.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        herramientas.isEmpty
                            ? 'Todavía no tienes herramientas. Pulsa "+ Nueva" para añadir la primera.'
                            : 'No hay resultados para "$_filtro".',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.textoSecundario),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: filtradas.length,
                      itemBuilder: (context, index) {
                        final h = filtradas[index];
                        final marcada = _seleccion.contains(h.id);
                        return CheckboxListTile(
                          value: marcada,
                          title: Text(h.nombre),
                          controlAffinity: ListTileControlAffinity.leading,
                          onChanged: (v) => _alternar(h.id, v),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    _seleccion.isEmpty
                        ? 'Cerrar'
                        : 'Listo (${_seleccion.length})',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}