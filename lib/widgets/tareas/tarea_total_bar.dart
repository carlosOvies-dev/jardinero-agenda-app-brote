import 'package:brote/theme/theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class TareaTotalBar extends StatelessWidget {
  static final _soloDecimalesPositivos =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));

  final TextEditingController totalCtrl;
  final String resumenCobro;
  final VoidCallback onTotalChanged;

  const TareaTotalBar({
    super.key,
    required this.totalCtrl,
    required this.resumenCobro,
    required this.onTotalChanged,
  });

  String? _validarTotal(String? v) {
    if (v == null || v.trim().isEmpty) return 'Obligatorio';
    final num = double.tryParse(v.trim().replaceAll(',', '.'));
    if (num == null || num < 0) return 'No válido';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: theme.dividerColor),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Precio orientativo total',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    resumenCobro,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textoSecundario,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 120,
              child: TextFormField(
                controller: totalCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [_soloDecimalesPositivos],
                textAlign: TextAlign.end,
                decoration: const InputDecoration(
                  suffixText: ' €',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                validator: _validarTotal,
                onChanged: (_) => onTotalChanged(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}