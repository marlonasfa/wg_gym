import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../models/usuario.dart';
import '../viewmodels/rutinas_viewmodel.dart';

class RutinasView extends StatelessWidget {
  const RutinasView({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vm = context.watch<RutinasViewModel>();
    final rutina = vm.rutinaActual;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t.tuObjetivo, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: Objetivo.values
              .map((o) => ChoiceChip(
            label: Text(t.objetivoNombre(o)),
            selected: vm.objetivo == o,
            selectedColor: AppTheme.gold,
            labelStyle: TextStyle(
              color: vm.objetivo == o ? AppTheme.black : Colors.white,
            ),
            onSelected: (_) => vm.seleccionarObjetivo(o),
          ))
              .toList(),
        ),
        const SizedBox(height: 24),
        Text(rutina.nombre,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: AppTheme.gold)),
        const SizedBox(height: 12),
        ...rutina.ejercicios.map((e) {
          final eq = vm.equipo(e.equipoId);
          return Card(
            color: AppTheme.surface,
            child: ListTile(
              leading:
              const Icon(Icons.fitness_center, color: AppTheme.gold),
              title: Text(e.nombre),
              subtitle: Text(
                '${t.seriesReps(e.series, e.repeticiones, t.grupoNombre(e.grupo))}\n'
                    '${t.equipoLabel(eq?.nombre ?? "-")}',
              ),
              isThreeLine: true,
            ),
          );
        }),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          icon: const Icon(Icons.search),
          label: Text(t.explorarCatalogo),
          onPressed: () => context.push('/catalogo'),
        ),
      ],
    );
  }
}