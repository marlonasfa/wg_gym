class EjercicioApi {
  final int id;
  final String categoria;
  final Map<String, String> nombres;
  final Map<String, String> descripciones;
  final List<String> imagenes;

  const EjercicioApi({
    required this.id,
    required this.categoria,
    required this.nombres,
    required this.descripciones,
    required this.imagenes,
  });

  static const _categoriasEs = <String, String>{
    'Abs': 'Abdomen',
    'Arms': 'Brazos',
    'Back': 'Espalda',
    'Calves': 'Pantorrillas',
    'Cardio': 'Cardio',
    'Chest': 'Pecho',
    'Legs': 'Piernas',
    'Shoulders': 'Hombros',
  };

  bool tieneIdioma(String lang) => (nombres[lang] ?? '').isNotEmpty;

  String nombre(String lang) => nombres[lang] ?? '';

  String descripcion(String lang) => descripciones[lang] ?? '';

  String? get imagenPrincipal => imagenes.isEmpty ? null : imagenes.first;

  String categoriaTexto(String lang) =>
      lang == 'es' ? (_categoriasEs[categoria] ?? categoria) : categoria;

  static String limpiarHtml(String html) {
    var t = html
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'</li>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&amp;', '&');
    t = t.replaceAll(RegExp(r'\n\s*\n+'), '\n');
    return t.trim();
  }
}