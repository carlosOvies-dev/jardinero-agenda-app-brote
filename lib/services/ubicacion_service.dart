import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class Coordenadas {
  final double latitud;
  final double longitud;

  const Coordenadas(this.latitud, this.longitud);
}

class UbicacionService {
  Future<Coordenadas> obtenerUbicacionActual() async {
    final servicioActivo = await Geolocator.isLocationServiceEnabled();
    if (!servicioActivo) {
      throw Exception('Activa el GPS del teléfono para obtener la ubicación.');
    }

    var permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.denied) {
      throw Exception('Permiso de ubicación denegado.');
    }

    if (permiso == LocationPermission.deniedForever) {
      throw Exception(
        'Permiso de ubicación bloqueado. Actívalo en los ajustes de la app.',
      );
    }

    final posicion = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    return Coordenadas(posicion.latitude, posicion.longitude);
  }

  Future<Coordenadas?> extraerDesdeEnlaceOTexto(String entrada) async {
    final texto = entrada.trim();
    if (texto.isEmpty) return null;

    final directas = _extraerDeCadena(texto);
    if (directas != null) return directas;

    // Si es un enlace acortado (ej. maps.app.goo.gl), seguimos la redirección
    final uri = _extraerUrl(texto);
    if (uri == null) return null;

    final urlResuelta = await _resolverRedireccion(uri);
    if (urlResuelta == null) return null;

    return _extraerDeCadena(urlResuelta);
  }

  Future<bool> abrirEnGoogleMaps({
    double? latitud,
    double? longitud,
    String? direccion,
  }) async {
    Uri? uri;

    if (latitud != null && longitud != null) {
      uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$latitud,$longitud',
      );
    } else if (direccion != null && direccion.trim().isNotEmpty) {
      final query = Uri.encodeComponent(direccion.trim());
      uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
    }

    if (uri == null) return false;

    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Coordenadas? _extraerDeCadena(String texto) {
    final decodificado = Uri.decodeFull(texto);

    // 1. Pin exacto en enlaces largos de Google Maps (!3dLAT!4dLNG)
    final patrones = <RegExp>[
      RegExp(r'!3d(-?\d+\.\d+)!4d(-?\d+\.\d+)'),
      // 2. Parámetros q=, query= o ll=
      RegExp(r'[?&](?:q|query|ll)=(-?\d+\.\d+)[,\s]+(-?\d+\.\d+)'),
      // 3. Coordenadas en la ruta (@LAT,LNG)
      RegExp(r'@(-?\d+\.\d+),(-?\d+\.\d+)'),
      // 4. Coordenadas pegadas a mano ("43.2851, -8.1742")
      RegExp(r'^\s*(-?\d+(?:\.\d+)?)\s*[,;\s]\s*(-?\d+(?:\.\d+)?)\s*$'),
    ];

    for (final regex in patrones) {
      final match = regex.firstMatch(decodificado);
      if (match != null) {
        final lat = double.tryParse(match.group(1)!);
        final lng = double.tryParse(match.group(2)!);
        if (_sonValidas(lat, lng)) {
          return Coordenadas(lat!, lng!);
        }
      }
    }

    return null;
  }

  bool _sonValidas(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    return lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180;
  }

  Uri? _extraerUrl(String texto) {
    final match = RegExp(r'https?://\S+').firstMatch(texto);
    if (match == null) return null;
    return Uri.tryParse(match.group(0)!);
  }

  Future<String?> _resolverRedireccion(Uri uri) async {
    final client = HttpClient();
    try {
      var actual = uri;
      for (var i = 0; i < 5; i++) {
        final request = await client.getUrl(actual);
        request.followRedirects = false;
        final response = await request.close();
        await response.drain<void>();

        final location = response.headers.value(HttpHeaders.locationHeader);
        if (response.isRedirect && location != null) {
          actual = actual.resolve(location);
          if (_extraerDeCadena(actual.toString()) != null) {
            return actual.toString();
          }
        } else {
          return actual.toString();
        }
      }
      return actual.toString();
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }
}