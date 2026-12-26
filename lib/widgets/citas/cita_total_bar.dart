import 'package:brote/theme/theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class CitaTotalBar extends StatelessWidget {
  static final _soloDecimales =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'));

  final TextEditingController totalCtrl;
  final String resumenCobro;
  final VoidCallback onTotalChanged;
  final VoidCallback? onGuardar;
  final bool guardando;

  const CitaTotalBar({
    super.key,
    required this.totalCtrl,
    required this.resumenCobro,
    required this.onTotalChanged,
    required this.onGuardar,
    this.guardando = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        decoration: const BoxDecoration(
          color: AppColors.superficie,
          border: Border(top: BorderSide(color: AppColors.bordeSuave)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total estimado',
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    resumenCobro,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textoSecundario,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 92,
              child: TextField(
                controller: totalCtrl,
                textAlign: TextAlign.end,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [_soloDecimales],
                onChanged: (_) => onTotalChanged(),
                decoration: const InputDecoration(
                  suffixText: '€',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 10),
            FilledButton(
              onPressed: guardando ? null : onGuardar,
              child: guardando
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}