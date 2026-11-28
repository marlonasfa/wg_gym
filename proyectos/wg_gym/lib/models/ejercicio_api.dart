class EjercicioApi {
  final int id;
  final String nombre;
  final String descripcion;
  final String categoria;

  const EjercicioApi({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.categoria,
  });

  static String limpiarHtml(String html) =>
      html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
}