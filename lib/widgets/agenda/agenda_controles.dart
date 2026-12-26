import 'package:material_ui/material_ui.dart';

enum AgendaModoPendientes { panel, botonArriba }

enum AgendaVistaCalendario { mes, semana, dia }

// =============================================================================
// SELECTOR TEMPORAL DE MODO DE PENDIENTES
// =============================================================================

class AgendaSelectorModoAvisoBar extends StatelessWidget {
  final AgendaModoPendientes modo;
  final ValueChanged<AgendaModoPendientes> onChanged;

  const AgendaSelectorModoAvisoBar({
    super.key,
    required this.modo,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<AgendaModoPendientes>(
          showSelectedIcon: false,
          style: const ButtonStyle(
            visualDensity: VisualDensity.compact,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          segments: const [
            ButtonSegment(
              value: AgendaModoPendientes.panel,
              label: Text('Panel desplegable'),
            ),
            ButtonSegment(
              value: AgendaModoPendientes.botonArriba,
              label: Text('Botón arriba'),
            ),
          ],
          selected: {modo},
          onSelectionChanged: (sel) => onChanged(sel.first),
        ),
      ),
    );
  }
}

// =============================================================================
// CABECERA DE FECHA Y BOTÓN HOY
// =============================================================================

class AgendaCabeceraFechaBar extends StatelessWidget {
  final String titulo;
  final VoidCallback onAnterior;
  final VoidCallback onSiguiente;
  final VoidCallback onVolverAHoy;
  final Widget? badgePendientes;

  const AgendaCabeceraFechaBar({
    super.key,
    required this.titulo,
    required this.onAnterior,
    required this.onSiguiente,
    required this.onVolverAHoy,
    this.badgePendientes,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 2, 12, 2),
      child: Row(
        children: [
          IconButton(
            onPressed: onAnterior,
            icon: const Icon(Icons.chevron_left),
            visualDensity: VisualDensity.compact,
            tooltip: 'Anterior',
          ),
          Expanded(
            child: GestureDetector(
              onTap: onVolverAHoy,
              child: Text(
                titulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          IconButton(
            onPressed: onSiguiente,
            icon: const Icon(Icons.chevron_right),
            visualDensity: VisualDensity.compact,
            tooltip: 'Siguiente',
          ),
          ?badgePendientes,
          TextButton(
            onPressed: onVolverAHoy,
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Hoy'),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SELECTOR DE ESCALA (MES / SEMANA / DÍA Y L-V / L-D)
// =============================================================================

class AgendaSelectorEscalaBar extends StatelessWidget {
  final AgendaVistaCalendario vista;
  final bool incluirFinde;
  final ValueChanged<AgendaVistaCalendario> onVistaChanged;
  final ValueChanged<bool> onIncluirFindeChanged;

  const AgendaSelectorEscalaBar({
    super.key,
    required this.vista,
    required this.incluirFinde,
    required this.onVistaChanged,
    required this.onIncluirFindeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 6),
      child: Row(
        children: [
          Expanded(
            child: SegmentedButton<AgendaVistaCalendario>(
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              segments: const [
                ButtonSegment(
                  value: AgendaVistaCalendario.mes,
                  label: Text('Mes'),
                ),
                ButtonSegment(
                  value: AgendaVistaCalendario.semana,
                  label: Text('Semana'),
                ),
                ButtonSegment(
                  value: AgendaVistaCalendario.dia,
                  label: Text('Día'),
                ),
              ],
              selected: {vista},
              onSelectionChanged: (sel) => onVistaChanged(sel.first),
            ),
          ),
          if (vista == AgendaVistaCalendario.semana) ...[
            const SizedBox(width: 8),
            SegmentedButton<bool>(
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              segments: const [
                ButtonSegment(value: false, label: Text('L-V')),
                ButtonSegment(value: true, label: Text('L-D')),
              ],
              selected: {incluirFinde},
              onSelectionChanged: (sel) => onIncluirFindeChanged(sel.first),
            ),
          ],
        ],
      ),
    );
  }
}