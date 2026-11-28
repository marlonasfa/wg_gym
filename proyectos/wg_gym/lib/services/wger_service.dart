import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ejercicio_api.dart';

class WgerService {
  static const _base = 'https://wger.de/api/v2';
  static const _espanol = 4;
  static const _ingles = 2;

  Future<List<EjercicioApi>> obtenerEjercicios() async {
    final uri = Uri.parse('$_base/exerciseinfo/?limit=150');
    final resp = await http.get(uri).timeout(const Duration(seconds: 20));
    if (resp.statusCode != 200) {
      throw Exception('Error ${resp.statusCode}');
    }

    final data = jsonDecode(utf8.decode(resp.bodyBytes)) as Map<String, dynamic>;
    final resultados = (data['results'] as List).cast<Map<String, dynamic>>();
    final lista = <EjercicioApi>[];

    for (final e in resultados) {
      final traducciones =
      (e['translations'] as List? ?? []).cast<Map<String, dynamic>>();

      Map<String, dynamic>? elegida;
      for (final t in traducciones) {
        if (t['language'] == _espanol) elegida = t;
      }
      if (elegida == null) {
        for (final t in traducciones) {
          if (t['language'] == _ingles) elegida = t;
        }
      }
      if (elegida == null) continue;

      final categoria = e['category'];
      lista.add(EjercicioApi(
        id: e['id'] as int,
        nombre: (elegida['name'] ?? 'Sin nombre') as String,
        descripcion:
        EjercicioApi.limpiarHtml((elegida['description'] ?? '') as String),
        categoria: categoria is Map
            ? (categoria['name'] ?? 'General') as String
            : 'General',
      ));
    }
    return lista;
  }
}