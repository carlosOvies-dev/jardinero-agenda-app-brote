import 'package:brote/data/enums.dart';
import 'package:brote/models/cliente_con_rutinarias.dart';
import 'package:brote/models/tarea_con_herramientas.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class ClienteRutinariasSection extends StatelessWidget {
  final List<TareaConHerramientas> catalogoTareas;
  final List<RutinaClienteInput> rutinarias;
  final ValueChanged<List<RutinaClienteInput>> onChanged;

  const ClienteRutinariasSection({
    super.key,
    required this.catalogoTareas,
    required this.rutinarias,
    required this.onChanged,
  });

  Future<void> _abrirEditor(
    BuildContext context, {
    int? indiceEdicion,
  }) async {
    final existente = indiceEdicion != null ? rutinarias[indiceEdicion] : null;
    final idsOcupados = rutinarias
        .where((r) => r.tareaId != existente?.tareaId)
        .map((r) => r.tareaId)
        .toSet();

    final disponibles = catalogoTareas
        .where((item) => !idsOcupados.contains(item.tarea.id))
        .toList();

    if (disponibles.isEmpty) return;

    final resultado = await showModalBottomSheet<RutinaClienteInput>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _RutinaBottomSheet(
        tareasDisponibles: disponibles,
        rutinaInicial: existente,
      ),
    );

    if (resultado == null) return;

    final nuevaLista = List<RutinaClienteInput>.from(rutinarias);
    if (indiceEdicion != null) {
      nuevaLista[indiceEdicion] = resultado;
    } else {
      nuevaLista.add(resultado);
    }
    onChanged(nuevaLista);
  }

  void _eliminar(int index) {
    final nuevaLista = List<RutinaClienteInput>.from(rutinarias)
      ..removeAt(index);
    onChanged(nuevaLista);
  }

  String _resumenRutina(
    RutinaClienteInput r,
    TareaConHerramientas tareaItem,
  ) {
    final partes = <String>[];
    if (r.frecuenciaDias != null) {
      partes.add('Cada ${r.frecuenciaDias} días');
    }
    if (r.duracionMin != null) {
      final horas = (r.duracionMin! / 60)
          .toStringAsFixed(1)
          .replaceAll('.0', '');
      partes.add('${horas}h');
    }
    if (r.precioAcordado != null) {
      final precio = r.precioAcordado!
          .toStringAsFixed(2)
          .replaceAll(RegExp(r'\.?0+$'), '');
      final sufijo = switch (tareaItem.tarea.tipoCobro) {
        TipoCobro.horas => '€/h',
        TipoCobro.cerrado => '€',
        TipoCobro.unidad => '€/ud',
      };
      partes.add('$precio $sufijo');
    }
    return partes.isEmpty ? 'Usa valores del catálogo' : partes.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mapaTareas = {
      for (final item in catalogoTareas) item.tarea.id: item,
    };
    final quedanDisponibles = rutinarias.length < catalogoTareas.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '4. TAREAS HABITUALES (OPCIONAL)',
          style: theme.textTheme.labelLarge,
        ),
        const SizedBox(height: 6),
        Text(
          'Guarda los servicios frecuentes y su precio o duración especial para esta casa.',
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
        ),
        const SizedBox(height: 10),
        if (catalogoTareas.isEmpty)
          const Text(
            'Crea primero tus tareas en la pestaña Tareas para poder asignarlas.',
            style: TextStyle(color: Colors.black54),
          )
        else ...[
          for (var i = 0; i < rutinarias.length; i++)
            if (mapaTareas.containsKey(rutinarias[i].tareaId))
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  onTap: () => _abrirEditor(context, indiceEdicion: i),
                  leading: Text(
                    mapaTareas[rutinarias[i].tareaId]!.tarea.icono,
                    style: const TextStyle(fontSize: 22),
                  ),
                  title: Text(
                    mapaTareas[rutinarias[i].tareaId]!.tarea.nombre,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    _resumenRutina(
                      rutinarias[i],
                      mapaTareas[rutinarias[i].tareaId]!,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => _eliminar(i),
                  ),
                ),
              ),
          if (quedanDisponibles)
            OutlinedButton.icon(
              onPressed: () => _abrirEditor(context),
              icon: const Icon(Icons.add),
              label: const Text('Añadir tarea habitual'),
            ),
        ],
      ],
    );
  }
}

class _RutinaBottomSheet extends StatefulWidget {
  final List<TareaConHerramientas> tareasDisponibles;
  final RutinaClienteInput? rutinaInicial;

  const _RutinaBottomSheet({
    required this.tareasDisponibles,
    this.rutinaInicial,
  });

  @override
  State<_RutinaBottomSheet> createState() => _RutinaBottomSheetState();
}

class _RutinaBottomSheetState extends State<_RutinaBottomSheet> {
  static final _soloDecimales =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));

  late int _tareaId;
  late final TextEditingController _frecuenciaCtrl;
  late final TextEditingController _horasCtrl;
  late final TextEditingController _precioCtrl;

  @override
  void initState() {
    super.initState();
    final inicial = widget.rutinaInicial;
    _tareaId = inicial?.tareaId ?? widget.tareasDisponibles.first.tarea.id;
    _frecuenciaCtrl = TextEditingController(
      text: inicial?.frecuenciaDias?.toString() ?? '',
    );
    _horasCtrl = TextEditingController(
      text: inicial?.duracionMin != null
          ? (inicial!.duracionMin! / 60)
              .toStringAsFixed(1)
              .replaceAll('.0', '')
          : '',
    );
    _precioCtrl = TextEditingController(
      text: inicial?.precioAcordado != null
          ? inicial!.precioAcordado!
              .toStringAsFixed(2)
              .replaceAll(RegExp(r'\.?0+$'), '')
          : '',
    );
  }

  @override
  void dispose() {
    _frecuenciaCtrl.dispose();
    _horasCtrl.dispose();
    _precioCtrl.dispose();
    super.dispose();
  }

  TareaConHerramientas get _tareaActual => widget.tareasDisponibles
      .firstWhere((item) => item.tarea.id == _tareaId);

  void _guardar() {
    final frecuencia = int.tryParse(_frecuenciaCtrl.text.trim());
    final horas =
        double.tryParse(_horasCtrl.text.trim().replaceAll(',', '.'));
    final precio =
        double.tryParse(_precioCtrl.text.trim().replaceAll(',', '.'));

    Navigator.pop(
      context,
      RutinaClienteInput(
        tareaId: _tareaId,
        frecuenciaDias: (frecuencia != null && frecuencia > 0)
            ? frecuencia
            : null,
        duracionMin:
            (horas != null && horas > 0) ? (horas * 60).round() : null,
        precioAcordado: (precio != null && precio >= 0) ? precio : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tarea = _tareaActual.tarea;
    final etiquetaPrecio = switch (tarea.tipoCobro) {
      TipoCobro.horas => 'Precio acordado (€/h)',
      TipoCobro.cerrado => 'Precio cerrado acordado (€)',
      TipoCobro.unidad => 'Precio por unidad acordado (€)',
    };
    final tarifaCatalogo = tarea.tarifaDefecto;
    final hintPrecio = tarifaCatalogo != null
        ? 'Catálogo: ${tarifaCatalogo.toStringAsFixed(0)} €'
        : 'Opcional';

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.rutinaInicial == null
                  ? 'Nueva tarea habitual'
                  : 'Editar tarea habitual',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<int>(
              initialValue: _tareaId,
              decoration: const InputDecoration(
                labelText: 'Tarea del catálogo',
                border: OutlineInputBorder(),
              ),
              items: widget.tareasDisponibles.map((item) {
                return DropdownMenuItem(
                  value: item.tarea.id,
                  child: Text('${item.tarea.icono} ${item.tarea.nombre}'),
                );
              }).toList(),
              onChanged: (valor) {
                if (valor != null) setState(() => _tareaId = valor);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _frecuenciaCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Cada cuántos días (opcional)',
                hintText: 'Ej. 15',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [7, 15, 30].map((dias) {
                return ActionChip(
                  label: Text('Cada $dias d'),
                  onPressed: () => _frecuenciaCtrl.text = '$dias',
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _horasCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [_soloDecimales],
                    decoration: InputDecoration(
                      labelText: 'Duración (h)',
                      hintText:
                          'Catálogo: ${(tarea.duracionMin / 60).toStringAsFixed(1).replaceAll('.0', '')}h',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _precioCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [_soloDecimales],
                    decoration: InputDecoration(
                      labelText: etiquetaPrecio,
                      hintText: hintPrecio,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _guardar,
                child: const Text('Guardar tarea habitual'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}