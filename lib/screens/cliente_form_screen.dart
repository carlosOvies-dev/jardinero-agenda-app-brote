import 'package:brote/models/models.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/services/foto_service.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/clientes/cliente_datos_section.dart';
import 'package:brote/widgets/clientes/cliente_foto_section.dart';
import 'package:brote/widgets/clientes/cliente_rutinarias_section.dart';
import 'package:brote/widgets/clientes/cliente_ubicacion_section.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ClienteFormScreen extends StatelessWidget {
  const ClienteFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final clienteExistente =
        ModalRoute.of(context)?.settings.arguments as ModelCliente?;
    return _ClienteFormBody(clienteExistente: clienteExistente);
  }
}

class _ClienteFormBody extends StatefulWidget {
  final ModelCliente? clienteExistente;

  const _ClienteFormBody({this.clienteExistente});

  @override
  State<_ClienteFormBody> createState() => _ClienteFormBodyState();
}

class _ClienteFormBodyState extends State<_ClienteFormBody> {
  final _formKey = GlobalKey<FormState>();
  final _fotoService = FotoService();
  final _ubicacionService = UbicacionService();

  late final TextEditingController _nombreCtrl;
  late final TextEditingController _telefonoCtrl;
  late final TextEditingController _direccionCtrl;
  late final TextEditingController _notasCtrl;
  final _enlaceMapsCtrl = TextEditingController();

  String? _fotoPath;
  double? _latitud;
  double? _longitud;
  late List<ModelRutinaCliente> _rutinarias;

  bool _cargandoFoto = false;
  bool _cargandoGps = false;
  bool _extrayendoEnlace = false;
  bool _guardando = false;

  bool get _esEdicion => widget.clienteExistente != null;

  @override
  void initState() {
    super.initState();
    final c = widget.clienteExistente ?? ModelCliente.empty();
    _nombreCtrl = TextEditingController(text: c.nombre);
    _telefonoCtrl = TextEditingController(text: c.telefono ?? '');
    _direccionCtrl = TextEditingController(text: c.direccion ?? '');
    _notasCtrl = TextEditingController(text: c.notas ?? '');
    _fotoPath = c.fotoCasaPath;
    _latitud = c.latitud;
    _longitud = c.longitud;
    _rutinarias = List<ModelRutinaCliente>.from(c.rutinarias);
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _telefonoCtrl.dispose();
    _direccionCtrl.dispose();
    _notasCtrl.dispose();
    _enlaceMapsCtrl.dispose();
    super.dispose();
  }

  void _mostrarAviso(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  Future<void> _seleccionarFoto(ImageSource origen) async {
    setState(() => _cargandoFoto = true);
    try {
      final nuevaRuta = await _fotoService.seleccionarFoto(origen);
      if (nuevaRuta != null && mounted) {
        setState(() => _fotoPath = nuevaRuta);
      }
    } catch (_) {
      _mostrarAviso('No se pudo obtener la foto.');
    } finally {
      if (mounted) setState(() => _cargandoFoto = false);
    }
  }

  Future<void> _obtenerGpsActual() async {
    setState(() => _cargandoGps = true);
    try {
      final coords = await _ubicacionService.obtenerUbicacionActual();
      if (!mounted) return;
      setState(() {
        _latitud = coords.latitud;
        _longitud = coords.longitud;
      });
      _mostrarAviso('Ubicación actual guardada.');
    } catch (e) {
      _mostrarAviso(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _cargandoGps = false);
    }
  }

  Future<void> _extraerDeEnlace() async {
    final texto = _enlaceMapsCtrl.text.trim();
    if (texto.isEmpty) {
      _mostrarAviso('Pega un enlace de Google Maps o unas coordenadas.');
      return;
    }

    setState(() => _extrayendoEnlace = true);
    try {
      final coords = await _ubicacionService.extraerDesdeEnlaceOTexto(texto);
      if (!mounted) return;
      if (coords == null) {
        _mostrarAviso('No se encontraron coordenadas en ese enlace.');
        return;
      }
      setState(() {
        _latitud = coords.latitud;
        _longitud = coords.longitud;
        _enlaceMapsCtrl.clear();
      });
      _mostrarAviso('Coordenadas extraídas correctamente.');
    } finally {
      if (mounted) setState(() => _extrayendoEnlace = false);
    }
  }

  Future<void> _probarEnMaps() async {
    final ok = await _ubicacionService.abrirEnGoogleMaps(
      latitud: _latitud,
      longitud: _longitud,
      direccion: _direccionCtrl.text,
    );
    if (!ok) _mostrarAviso('No se pudo abrir Google Maps.');
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate() || _guardando) return;

    setState(() => _guardando = true);
    try {
      final provider = Provider.of<ClientesProvider>(context, listen: false);
      final base = widget.clienteExistente ?? ModelCliente.empty();
      final fotoAnterior = widget.clienteExistente?.fotoCasaPath;

      final modelo = ModelCliente(
        id: base.id,
        nombre: _nombreCtrl.text,
        telefono: _telefonoCtrl.text,
        direccion: _direccionCtrl.text,
        latitud: _latitud,
        longitud: _longitud,
        fotoCasaPath: _fotoPath,
        notas: _notasCtrl.text,
        activo: true,
        rutinarias: _rutinarias,
      );

      if (_esEdicion) {
        await provider.editarCliente(modelo);
      } else {
        await provider.agregarCliente(modelo);
      }

      if (fotoAnterior != null && fotoAnterior != _fotoPath) {
        await _fotoService.eliminarFotoLocal(fotoAnterior);
      }

      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Future<void> _confirmarEliminar() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar cliente'),
        content: Text(
          '¿Seguro que quieres archivar a ${_nombreCtrl.text.trim()}? '
          'Sus citas pasadas se conservarán en el historial.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.estadoPeligro,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar != true || !mounted) return;

    await Provider.of<ClientesProvider>(
      context,
      listen: false,
    ).eliminarCliente(widget.clienteExistente!.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar cliente' : 'Nuevo cliente'),
        actions: [
          if (_esEdicion)
            IconButton(
              tooltip: 'Eliminar cliente',
              onPressed: _confirmarEliminar,
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.estadoPeligro,
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClienteFotoSection(
                fotoPath: _fotoPath,
                cargando: _cargandoFoto,
                onSeleccionarOrigen: _seleccionarFoto,
                onQuitarFoto: () => setState(() => _fotoPath = null),
              ),
              const Divider(height: 32),
              ClienteDatosSection(
                nombreCtrl: _nombreCtrl,
                telefonoCtrl: _telefonoCtrl,
                direccionCtrl: _direccionCtrl,
                notasCtrl: _notasCtrl,
              ),
              const Divider(height: 32),
              ClienteUbicacionSection(
                latitud: _latitud,
                longitud: _longitud,
                cargandoGps: _cargandoGps,
                extrayendoEnlace: _extrayendoEnlace,
                enlaceCtrl: _enlaceMapsCtrl,
                onObtenerGpsActual: _obtenerGpsActual,
                onExtraerDeEnlace: _extraerDeEnlace,
                onProbarEnMaps: _probarEnMaps,
                onLimpiarUbicacion: () => setState(() {
                  _latitud = null;
                  _longitud = null;
                }),
              ),
              const Divider(height: 32),
              Consumer<TareasProvider>(
                builder: (_, tareasProv, _) {
                  return ClienteRutinariasSection(
                    catalogoTareas: tareasProv.tareas,
                    rutinarias: _rutinarias,
                    onChanged: (lista) => setState(() => _rutinarias = lista),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: _guardando ? null : _guardar,
            icon: _guardando
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.superficie,
                    ),
                  )
                : const Icon(Icons.check),
            label: Text(_esEdicion ? 'Guardar cambios' : 'Guardar cliente'),
          ),
        ),
      ),
    );
  }
}