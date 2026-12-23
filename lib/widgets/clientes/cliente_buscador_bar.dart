import 'package:material_ui/material_ui.dart';

class ClienteBuscadorBar extends StatefulWidget {
  final String valorInicial;
  final ValueChanged<String> onChanged;

  const ClienteBuscadorBar({
    super.key,
    required this.valorInicial,
    required this.onChanged,
  });

  @override
  State<ClienteBuscadorBar> createState() => _ClienteBuscadorBarState();
}

class _ClienteBuscadorBarState extends State<ClienteBuscadorBar> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.valorInicial);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _limpiar() {
    _ctrl.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        controller: _ctrl,
        textInputAction: TextInputAction.search,
        onChanged: (valor) {
          widget.onChanged(valor);
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: 'Buscar por nombre, zona o teléfono...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _ctrl.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: _limpiar,
                )
              : null,
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}