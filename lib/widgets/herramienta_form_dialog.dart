import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/providers/herramientas_provider.dart';

Future<void> mostrarDialogoHerramienta(
  BuildContext context, {
  Herramienta? herramienta,
}) {
  return showDialog(
    context: context,
    builder: (_) => _HerramientaFormDialog(herramienta: herramienta),
  );
}

class _HerramientaFormDialog extends StatefulWidget {
  final Herramienta? herramienta;

  const _HerramientaFormDialog({this.herramienta});

  @override
  State<_HerramientaFormDialog> createState() => _HerramientaFormDialogState();
}

class _HerramientaFormDialogState extends State<_HerramientaFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _intervaloCtrl;
  late final TextEditingController _horasRevisionCtrl;
  late final TextEditingController _horasTotalesCtrl;
  late final TextEditingController _notasCtrl;
  late bool _requiereMantenimiento;

  bool get _esEdicion => widget.herramienta != null;

  @override
  void initState() {
    super.initState();
    final h = widget.herramienta;
    _nombreCtrl = TextEditingController(text: h?.nombre ?? '');
    _requiereMantenimiento = h?.requiereMantenimiento ?? false;
    _intervaloCtrl = TextEditingController(
      text: h?.intervaloHoras?.toString() ?? '50',
    );
    _horasRevisionCtrl = TextEditingController(
      text: (h?.horasDesdeRevision ?? 0).toString(),
    );
    _horasTotalesCtrl = TextEditingController(
      text: (h?.horasTotales ?? 0).toString(),
    );
    _notasCtrl = TextEditingController(text: h?.notasTecnicas ?? '');
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _intervaloCtrl.dispose();
    _horasRevisionCtrl.dispose();
    _horasTotalesCtrl.dispose();
    _notasCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<HerramientasProvider>();
    final intervalo = int.tryParse(_intervaloCtrl.text.trim());
    final horasRev = double.tryParse(_horasRevisionCtrl.text.trim()) ?? 0;
    final horasTot = double.tryParse(_horasTotalesCtrl.text.trim()) ?? 0;

    if (_esEdicion) {
      await provider.editarHerramienta(
        widget.herramienta!,
        nombre: _nombreCtrl.text,
        requiereMantenimiento: _requiereMantenimiento,
        horasTotales: _requiereMantenimiento ? horasTot : 0,
        horasDesdeRevision: _requiereMantenimiento ? horasRev : 0,
        intervaloHoras: _requiereMantenimiento ? intervalo : null,
        notasTecnicas: _requiereMantenimiento ? _notasCtrl.text : null,
      );
    } else {
      await provider.agregarHerramienta(
        nombre: _nombreCtrl.text,
        requiereMantenimiento: _requiereMantenimiento,
        horasTotales: _requiereMantenimiento ? horasTot : 0,
        horasDesdeRevision: _requiereMantenimiento ? horasRev : 0,
        intervaloHoras: _requiereMantenimiento ? intervalo : null,
        notasTecnicas: _requiereMantenimiento ? _notasCtrl.text : null,
      );
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_esEdicion ? 'Editar herramienta' : 'Nueva herramienta'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Nombre *',
                  hintText: 'Ej. Desbrozadora Stihl FS 240',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Introduce un nombre' : null,
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Requiere mantenimiento'),
                subtitle: const Text('Máquinas con motor o revisión por horas'),
                value: _requiereMantenimiento,
                onChanged: (v) => setState(() => _requiereMantenimiento = v),
              ),
              if (_requiereMantenimiento) ...[
                const SizedBox(height: 8),
                TextFormField(
                  controller: _intervaloCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Revisión cada (horas)',
                    hintText: '50',
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _horasRevisionCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Horas parciales',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _horasTotalesCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Horas totales',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _notasCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas técnicas',
                    hintText: 'Ej. Mezcla 1:50, hilo 3mm, aceite 10W-30',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (_esEdicion)
          TextButton(
            onPressed: () async {
              await context
                  .read<HerramientasProvider>()
                  .eliminarHerramienta(widget.herramienta!.id);
              if (context.mounted) Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _guardar,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}