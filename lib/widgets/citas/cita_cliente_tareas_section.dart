import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:material_ui/material_ui.dart';

class CitaClienteTareasSection extends StatelessWidget {
  final List<ModelCliente> clientes;
  final List<ModelTarea> catalogoTareas;
  final ModelCliente? clienteSeleccionado;
  final Set<int> tareasSeleccionadasIds;
  final ValueChanged<ModelCliente> onClienteChanged;
  final ValueChanged<int> onToggleTarea;

  const CitaClienteTareasSection({
    super.key,
    required this.clientes,
    required this.catalogoTareas,
    required this.clienteSeleccionado,
    required this.tareasSeleccionadasIds,
    required this.onClienteChanged,
    required this.onToggleTarea,
  });

  Future<void> _abrirSelectorCliente(BuildContext context) async {
    String filtro = '';
    final elegido = await showModalBottomSheet<ModelCliente>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final q = filtro.trim().toLowerCase();
            final filtrados = q.isEmpty
                ? clientes
                : clientes
                    .where(
                      (c) =>
                          c.nombre.toLowerCase().contains(q) ||
                          (c.direccion?.toLowerCase().contains(q) ?? false),
                    )
                    .toList();

            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                0,
                16,
                MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    autofocus: true,
                    onChanged: (v) => setModalState(() => filtro = v),
                    decoration: const InputDecoration(
                      hintText: 'Buscar cliente...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (filtrados.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Text(
                        'No hay clientes que coincidan.',
                        style: TextStyle(color: AppColors.textoSecundario),
                      ),
                    )
                  else
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(ctx).size.height * 0.45,
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: filtrados.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final c = filtrados[i];
                          return ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person_outline),
                            ),
                            title: Text(c.nombre),
                            subtitle: c.direccion != null &&
                                    c.direccion!.trim().isNotEmpty
                                ? Text(
                                    c.direccion!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : null,
                            onTap: () => Navigator.pop(ctx, c),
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

    if (elegido != null) {
      onClienteChanged(elegido);
    }
  }

  Future<void> _abrirSelectorOtrasTareas(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Añadir tarea del catálogo',
                style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              if (catalogoTareas.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    'Aún no tienes tareas en el catálogo.',
                    style: TextStyle(color: AppColors.textoSecundario),
                  ),
                )
              else
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(ctx).size.height * 0.5,
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: catalogoTareas.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final t = catalogoTareas[i];
                      final activa = tareasSeleccionadasIds.contains(t.id);
                      final precio = t.precioTotalDefecto ?? t.tarifaDefecto;

                      return ListTile(
                        leading: Text(
                          t.icono,
                          style: const TextStyle(fontSize: 22),
                        ),
                        title: Text(t.nombre),
                        subtitle: precio != null && precio > 0
                            ? Text('${AgendaFechaUtils.formatearNumero(precio)} €')
                            : null,
                        trailing: Icon(
                          activa
                              ? Icons.check_circle
                              : Icons.add_circle_outline,
                          color: activa
                              ? AppColors.primario
                              : AppColors.textoSecundario,
                        ),
                        onTap: () {
                          onToggleTarea(t.id);
                          Navigator.pop(ctx);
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
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mapaTareas = {for (final t in catalogoTareas) t.id: t};
    final rutinarias = clienteSeleccionado?.rutinarias ?? const [];
    final idsRutinarias = rutinarias.map((r) => r.tareaId).toSet();

    final tareasExtra = tareasSeleccionadasIds
        .where((id) => !idsRutinarias.contains(id))
        .map((id) => mapaTareas[id])
        .whereType<ModelTarea>()
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('1. CLIENTE Y TAREAS', style: theme.textTheme.labelLarge),
        const SizedBox(height: 10),
        InkWell(
          onTap: () => _abrirSelectorCliente(context),
          borderRadius: BorderRadius.circular(12),
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Cliente *',
              prefixIcon: Icon(Icons.person_outline),
              suffixIcon: Icon(Icons.keyboard_arrow_down),
              border: OutlineInputBorder(),
            ),
            child: Text(
              clienteSeleccionado?.nombre ?? 'Toca para seleccionar cliente',
              style: TextStyle(
                color: clienteSeleccionado == null
                    ? AppColors.textoSecundario
                    : AppColors.textoPrincipal,
                fontWeight: clienteSeleccionado == null
                    ? FontWeight.normal
                    : FontWeight.w600,
              ),
            ),
          ),
        ),
        if (clienteSeleccionado?.direccion != null &&
            clienteSeleccionado!.direccion!.trim().isNotEmpty) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                AppIcons.ubicacion,
                size: 15,
                color: AppColors.textoSecundario,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  clienteSeleccionado!.direccion!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textoSecundario,
                  ),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 14),
        if (rutinarias.isNotEmpty) ...[
          Text(
            'Tareas habituales de ${clienteSeleccionado!.nombre}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textoSecundario,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: rutinarias.map((rutina) {
              final tarea = mapaTareas[rutina.tareaId];
              if (tarea == null) return const SizedBox.shrink();

              final seleccionada = tareasSeleccionadasIds.contains(tarea.id);
              final paleta = TareaPaleta.resolver(tarea.color);
              final precio = rutina.precioAcordado ??
                  tarea.precioTotalDefecto ??
                  tarea.tarifaDefecto;
              final sufijoPrecio = precio != null && precio > 0
                  ? ' · ${AgendaFechaUtils.formatearNumero(precio)} €'
                  : '';

              return FilterChip(
                selected: seleccionada,
                selectedColor: paleta.fondo,
                checkmarkColor: paleta.textoAcento,
                side: BorderSide(
                  color: seleccionada ? paleta.acento : AppColors.bordeSuave,
                ),
                label: Text('${tarea.icono} ${tarea.nombre}$sufijoPrecio'),
                onSelected: (_) => onToggleTarea(tarea.id),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
        ],
        if (tareasExtra.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tareasExtra.map((tarea) {
              final paleta = TareaPaleta.resolver(tarea.color);
              return InputChip(
                backgroundColor: paleta.fondo,
                side: BorderSide(color: paleta.acento),
                label: Text(
                  '${tarea.icono} ${tarea.nombre}',
                  style: TextStyle(
                    color: paleta.textoAcento,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onDeleted: () => onToggleTarea(tarea.id),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
        ],
        OutlinedButton.icon(
          onPressed: () => _abrirSelectorOtrasTareas(context),
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Otra tarea'),
        ),
      ],
    );
  }
}