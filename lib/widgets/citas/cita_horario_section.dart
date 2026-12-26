import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class CitaJornada {
  final DateTime fechaInicio;
  final int duracionMin;

  const CitaJornada({
    required this.fechaInicio,
    required this.duracionMin,
  });

  DateTime get fechaFin => fechaInicio.add(Duration(minutes: duracionMin));

  CitaJornada copyWith({
    DateTime? fechaInicio,
    int? duracionMin,
  }) {
    return CitaJornada(
      fechaInicio: fechaInicio ?? this.fechaInicio,
      duracionMin: duracionMin ?? this.duracionMin,
    );
  }
}

class CitaHorarioSection extends StatelessWidget {
  final List<CitaJornada> jornadas;
  final void Function(int index, CitaJornada jornada) onJornadaChanged;
  final VoidCallback onAgregarJornada;
  final ValueChanged<int> onEliminarJornada;

  const CitaHorarioSection({
    super.key,
    required this.jornadas,
    required this.onJornadaChanged,
    required this.onAgregarJornada,
    required this.onEliminarJornada,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final esMultiDia = jornadas.length > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('2. FECHA Y HORARIO', style: theme.textTheme.labelLarge),
        const SizedBox(height: 10),
        ...List.generate(jornadas.length, (i) {
          final jornada = jornadas[i];
          return Padding(
            padding: EdgeInsets.only(bottom: i < jornadas.length - 1 ? 10 : 0),
            child: _JornadaEditor(
              numeroJornada: esMultiDia ? i + 1 : null,
              jornada: jornada,
              onChanged: (nueva) => onJornadaChanged(i, nueva),
              onEliminar: esMultiDia ? () => onEliminarJornada(i) : null,
            ),
          );
        }),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: onAgregarJornada,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Añadir otra jornada'),
        ),
      ],
    );
  }
}

class _JornadaEditor extends StatefulWidget {
  final int? numeroJornada;
  final CitaJornada jornada;
  final ValueChanged<CitaJornada> onChanged;
  final VoidCallback? onEliminar;

  const _JornadaEditor({
    this.numeroJornada,
    required this.jornada,
    required this.onChanged,
    this.onEliminar,
  });

  @override
  State<_JornadaEditor> createState() => _JornadaEditorState();
}

class _JornadaEditorState extends State<_JornadaEditor> {
  static const _duracionesMin = [60, 90, 120, 180, 240, 480];
  static final _soloDecimales =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));

  late final TextEditingController _horasCtrl;

  @override
  void initState() {
    super.initState();
    _horasCtrl = TextEditingController(
      text: _formatearHoras(widget.jornada.duracionMin),
    );
  }

  @override
  void didUpdateWidget(covariant _JornadaEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.jornada.duracionMin != widget.jornada.duracionMin) {
      final actual = _parsearMinutos(_horasCtrl.text);
      if (actual != widget.jornada.duracionMin) {
        _horasCtrl.text = _formatearHoras(widget.jornada.duracionMin);
      }
    }
  }

  @override
  void dispose() {
    _horasCtrl.dispose();
    super.dispose();
  }

  String _formatearHoras(int min) {
    final horas = min / 60.0;
    if (horas % 1 == 0) return horas.toStringAsFixed(0);
    return horas
        .toStringAsFixed(2)
        .replaceAll(RegExp(r'\.?0+$'), '')
        .replaceAll('.', ',');
  }

  int? _parsearMinutos(String texto) {
    final limpio = texto.trim().replaceAll(',', '.');
    final horas = double.tryParse(limpio);
    if (horas == null || horas <= 0) return null;
    return (horas * 60).round();
  }

  void _aplicarDuracion(int min) {
    _horasCtrl.text = _formatearHoras(min);
    widget.onChanged(widget.jornada.copyWith(duracionMin: min));
  }

  void _onHorasManualChanged(String texto) {
    final min = _parsearMinutos(texto);
    if (min != null) {
      widget.onChanged(widget.jornada.copyWith(duracionMin: min));
    }
  }

  Future<void> _elegirFecha(BuildContext context) async {
    final actual = widget.jornada.fechaInicio;
    final elegida = await showDatePicker(
      context: context,
      initialDate: actual,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (elegida == null) return;

    widget.onChanged(
      widget.jornada.copyWith(
        fechaInicio: DateTime(
          elegida.year,
          elegida.month,
          elegida.day,
          actual.hour,
          actual.minute,
        ),
      ),
    );
  }

  Future<void> _elegirHora(BuildContext context) async {
    final actual = widget.jornada.fechaInicio;
    final elegida = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(actual),
    );
    if (elegida == null) return;

    widget.onChanged(
      widget.jornada.copyWith(
        fechaInicio: DateTime(
          actual.year,
          actual.month,
          actual.day,
          elegida.hour,
          elegida.minute,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contenido = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.numeroJornada != null) ...[
          Row(
            children: [
              Text(
                'Jornada ${widget.numeroJornada}',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primario,
                ),
              ),
              const Spacer(),
              if (widget.onEliminar != null)
                IconButton(
                  onPressed: widget.onEliminar,
                  icon: const Icon(Icons.close, size: 18),
                  tooltip: 'Quitar jornada',
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 6),
        ],
        Row(
          children: [
            Expanded(
              flex: 3,
              child: OutlinedButton.icon(
                onPressed: () => _elegirFecha(context),
                icon: const Icon(AppIcons.calendario, size: 18),
                label: Text(
                  AgendaFechaUtils.tituloDia(widget.jornada.fechaInicio),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: OutlinedButton.icon(
                onPressed: () => _elegirHora(context),
                icon: const Icon(AppIcons.estadoPendiente, size: 18),
                label: Text(AgendaFechaUtils.hora(widget.jornada.fechaInicio)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text(
              'Duración',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 88,
              child: TextField(
                controller: _horasCtrl,
                textAlign: TextAlign.end,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [_soloDecimales],
                onChanged: _onHorasManualChanged,
                decoration: const InputDecoration(
                  suffixText: 'h',
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Spacer(),
            Text(
              'Fin: ${AgendaFechaUtils.hora(widget.jornada.fechaFin)}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textoSecundario,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: _duracionesMin.map((min) {
            return ChoiceChip(
              label: Text('${_formatearHoras(min)}h'),
              selected: widget.jornada.duracionMin == min,
              onSelected: (_) => _aplicarDuracion(min),
            );
          }).toList(),
        ),
      ],
    );

    if (widget.numeroJornada == null) return contenido;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.superficieSuave,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.bordeSuave),
      ),
      child: contenido,
    );
  }
}