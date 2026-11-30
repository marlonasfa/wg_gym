
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/catalogo_viewmodel.dart';

class CatalogoView extends StatefulWidget {
  const CatalogoView({super.key});

  @override
  State<CatalogoView> createState() => _CatalogoViewState();
}

class _CatalogoViewState extends State<CatalogoView> {
  final _buscar = TextEditingController();

  @override
  void dispose() {
    _buscar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vm = context.watch<CatalogoViewModel>();
    final lang =
    Localizations.localeOf(context).languageCode == 'en' ? 'en' : 'es';

    return Scaffold(
      appBar: AppBar(title: Text(t.catalogoTitulo)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _buscar,
              decoration: InputDecoration(
                labelText: t.buscarEjercicio,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _buscar.clear();
                    vm.filtrar('');
                  },
                ),
              ),
              onChanged: vm.filtrar,
            ),
          ),
          Expanded(child: _contenido(t, vm, lang)),
        ],
      ),
    );
  }

  Widget _contenido(AppLocalizations t, CatalogoViewModel vm, String lang) {
    if (vm.cargando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.hayError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.errorCatalogo, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: vm.cargar,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(160, 48),
              ),
              child: Text(t.reintentar),
            ),
          ],
        ),
      );
    }
    final lista = vm.ejerciciosPara(lang);
    if (lista.isEmpty) {
      return Center(child: Text(t.sinResultados));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final e = lista[i];
        final descripcion = e.descripcion(lang);
        return Card(
          color: AppTheme.surface,
          clipBehavior: Clip.antiAlias,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            leading: _Miniatura(url: e.imagenPrincipal),
            title: Text(
              e.nombre(lang),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              e.categoriaTexto(lang),
              style: const TextStyle(color: AppTheme.gold),
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            expandedAlignment: Alignment.centerLeft,
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (e.imagenes.isNotEmpty) ...[
                SizedBox(
                  height: 170,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: e.imagenes.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (_, k) => _Foto(url: e.imagenes[k]),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                descripcion.isEmpty ? t.sinDescripcion : descripcion,
                style: const TextStyle(height: 1.4),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Miniatura extends StatelessWidget {
  final String? url;
  const _Miniatura({this.url});

  @override
  Widget build(BuildContext context) {
    final icono = Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: AppTheme.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.fitness_center, color: AppTheme.gold),
    );
    if (url == null) return icono;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        url!,
        width: 52,
        height: 52,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        errorBuilder: (_, _, _) => icono,
      ),
    );
  }
}

class _Foto extends StatelessWidget {
  final String url;
  const _Foto({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 230,
        color: Colors.white,
        child: Image.network(
          url,
          fit: BoxFit.contain,
          webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          loadingBuilder: (context, child, progreso) => progreso == null
              ? child
              : const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorBuilder: (context, error, stack) {
            debugPrint('Foto no cargó: $url -> $error');
            return const Center(
              child: Icon(Icons.image_not_supported_outlined,
                  color: Colors.black45),
            );
          },
        ),
      ),
    );
  }
}