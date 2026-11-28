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
          Expanded(child: _contenido(t, vm)),
        ],
      ),
    );
  }

  Widget _contenido(AppLocalizations t, CatalogoViewModel vm) {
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
    final lista = vm.ejercicios;
    if (lista.isEmpty) {
      return Center(child: Text(t.sinResultados));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final e = lista[i];
        return Card(
          color: AppTheme.surface,
          child: ExpansionTile(
            leading: const Icon(Icons.fitness_center, color: AppTheme.gold),
            title: Text(e.nombre),
            subtitle: Text(e.categoria),
            childrenPadding: const EdgeInsets.all(16),
            expandedAlignment: Alignment.centerLeft,
            children: [
              Text(e.descripcion.isEmpty ? t.sinDescripcion : e.descripcion),
            ],
          ),
        );
      },
    );
  }
}