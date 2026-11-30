import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ejercicio_api.dart';

class WgerService {
  static const _host = 'https://wger.de';
  static const _base = '$_host/api/v2';
  static const _espanol = 4;
  static const _ingles = 2;
  static const _porPagina = 100;
  static const _paginas = 3;

  Future<List<EjercicioApi>> obtenerEjercicios() async {
    final paginas = await Future.wait<List<Map<String, dynamic>>>([
      _pagina(0),
      for (var i = 1; i < _paginas; i++)
        _pagina(i * _porPagina).catchError((_) => <Map<String, dynamic>>[]),
    ]);

    final vistos = <int>{};
    final lista = <EjercicioApi>[];
    for (final pagina in paginas) {
      for (final e in pagina) {
        final id = e['id'] as int;
        if (!vistos.add(id)) continue;
        final ejercicio = _convertir(e);
        if (ejercicio != null) lista.add(ejercicio);
      }
    }
    return lista;
  }

  Future<List<Map<String, dynamic>>> _pagina(int offset) async {
    final uri =
    Uri.parse('$_base/exerciseinfo/?limit=$_porPagina&offset=$offset');
    final resp = await http.get(uri).timeout(const Duration(seconds: 25));
    if (resp.statusCode != 200) {
      throw Exception('Error ${resp.statusCode}');
    }
    final data =
    jsonDecode(utf8.decode(resp.bodyBytes)) as Map<String, dynamic>;
    return (data['results'] as List).cast<Map<String, dynamic>>();
  }

  EjercicioApi? _convertir(Map<String, dynamic> e) {
    final nombres = <String, String>{};
    final descripciones = <String, String>{};

    final traducciones =
    (e['translations'] as List? ?? []).cast<Map<String, dynamic>>();
    for (final t in traducciones) {
      final lang = t['language'];
      final clave = lang == _espanol
          ? 'es'
          : lang == _ingles
          ? 'en'
          : null;
      if (clave == null) continue;
      final nombre = ((t['name'] ?? '') as String).trim();
      if (nombre.isEmpty) continue;
      nombres[clave] = nombre;
      descripciones[clave] =
          EjercicioApi.limpiarHtml((t['description'] ?? '') as String);
    }
    if (nombres.isEmpty) return null;

    final fotos =
    (e['images'] as List? ?? []).cast<Map<String, dynamic>>().toList();
    fotos.sort((a, b) => (b['is_main'] == true ? 1 : 0)
        .compareTo(a['is_main'] == true ? 1 : 0));
    final imagenes = <String>[];
    for (final f in fotos) {
      final url = (f['image'] ?? '') as String;
      if (url.isEmpty) continue;
      imagenes.add(url.startsWith('http') ? url : '$_host$url');
    }

    final categoria = e['category'];
    return EjercicioApi(
      id: e['id'] as int,
      categoria: categoria is Map
          ? (categoria['name'] ?? 'General') as String
          : 'General',
      nombres: nombres,
      descripciones: descripciones,
      imagenes: imagenes,
    );
  }
}