import 'package:brote/data/enums.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class TareaCobroSection extends StatelessWidget {
  static final _soloDecimalesPositivos =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));
  static final _soloEnterosPositivos = FilteringTextInputFormatter.digitsOnly;

  final TipoCobro tipoCobro;
  final ValueChanged<TipoCobro> onTipoCobroChanged;
  final TextEditingController duracionHorasCtrl;
  final TextEditingController tarifaCtrl;
  final TextEditingController unidadesCtrl;
  final bool llevarRestos;
  final ValueChanged<bool> onLlevarRestosChanged;
  final TextEditingController restosCtrl;
  final VoidCallback onValoresChanged;

  const TareaCobroSection({
    super.key,
    required this.tipoCobro,
    required this.onTipoCobroChanged,
    required this.duracionHorasCtrl,
    required this.tarifaCtrl,
    required this.unidadesCtrl,
    required this.llevarRestos,
    required this.onLlevarRestosChanged,
    required this.restosCtrl,
    required this.onValoresChanged,
  });

  double? _parseNum(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v.trim().replaceAll(',', '.'));
  }

  String? _validarImporte(String? v) {
    final num = _parseNum(v);
    if (num == null || num < 0) return 'Importe no válido';
    return null;
  }

  Widget _buildCamposCobro() {
    switch (tipoCobro) {
      case TipoCobro.horas:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: tarifaCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [_soloDecimalesPositivos],
              decoration: const InputDecoration(
                labelText: 'Precio por hora (€/h)',
                border: OutlineInputBorder(),
              ),
              validator: _validarImporte,
              onChanged: (_) => onValoresChanged(),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [25, 50].map((v) {
                return ActionChip(
                  label: Text('$v €/h'),
                  onPressed: () {
                    tarifaCtrl.text = '$v';
                    onValoresChanged();
                  },
                );
              }).toList(),
            ),
          ],
        );

      case TipoCobro.cerrado:
        return TextFormField(
          controller: tarifaCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [_soloDecimalesPositivos],
          decoration: const InputDecoration(
            labelText: 'Precio cerrado (€)',
            hintText: 'Ej. 120',
            border: OutlineInputBorder(),
          ),
          validator: _validarImporte,
          onChanged: (_) => onValoresChanged(),
        );

      case TipoCobro.unidad:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: tarifaCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [_soloDecimalesPositivos],
                decoration: const InputDecoration(
                  labelText: 'Precio por unidad (€)',
                  hintText: 'Ej. 30',
                  border: OutlineInputBorder(),
                ),
                validator: _validarImporte,
                onChanged: (_) => onValoresChanged(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: unidadesCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [_soloEnterosPositivos],
                decoration: const InputDecoration(
                  labelText: 'Unidades',
                  hintText: '1',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final num = int.tryParse(v?.trim() ?? '');
                  if (num == null || num < 1) return 'Mín. 1';
                  return null;
                },
                onChanged: (_) => onValoresChanged(),
              ),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 2. DURACIÓN ESTIMADA
        Text('2. DURACIÓN ESTIMADA', style: labelStyle),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 115,
              child: TextFormField(
                controller: duracionHorasCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [_soloDecimalesPositivos],
                decoration: const InputDecoration(
                  labelText: 'Horas',
                  suffixText: 'h',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final num = _parseNum(v);
                  if (num == null || num <= 0) return 'Mayor que 0';
                  return null;
                },
                onChanged: (_) => onValoresChanged(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [1, 2, 3, 4].map((h) {
                    return ActionChip(
                      label: Text('${h}h'),
                      onPressed: () {
                        duracionHorasCtrl.text = '$h';
                        onValoresChanged();
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
        const Divider(height: 32),

        // 3. COBRO Y RESTOS
        Text('3. COBRO Y RESTOS', style: labelStyle),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<TipoCobro>(
            segments: const [
              ButtonSegment(value: TipoCobro.horas, label: Text('Por horas')),
              ButtonSegment(value: TipoCobro.cerrado, label: Text('Cerrado')),
              ButtonSegment(value: TipoCobro.unidad, label: Text('Unidad')),
            ],
            selected: {tipoCobro},
            onSelectionChanged: (s) => onTipoCobroChanged(s.first),
          ),
        ),
        const SizedBox(height: 14),
        _buildCamposCobro(),
        const SizedBox(height: 8),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Llevar restos'),
          value: llevarRestos,
          onChanged: (v) => onLlevarRestosChanged(v ?? false),
        ),
        if (llevarRestos)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 120,
                child: TextFormField(
                  controller: restosCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [_soloDecimalesPositivos],
                  decoration: const InputDecoration(
                    labelText: 'Restos (€)',
                    border: OutlineInputBorder(),
                  ),
                  validator: _validarImporte,
                  onChanged: (_) => onValoresChanged(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 6,
                    children: [15, 20].map((v) {
                      return ActionChip(
                        label: Text('+$v €'),
                        onPressed: () {
                          restosCtrl.text = '$v';
                          onValoresChanged();
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}