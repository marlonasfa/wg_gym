import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../models/reserva.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/reservas_viewmodel.dart';
import '../viewmodels/rutinas_viewmodel.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  /// Reservas de los últimos 7 días contando hacia adelante desde hoy.
  List<int> _porDia(List<Reserva> lista) {
    final hoy = DateTime.now();
    final base = DateTime(hoy.year, hoy.month, hoy.day);
    return List.generate(7, (i) {
      final d = base.add(Duration(days: i));
      return lista
          .where((r) =>
      r.fecha.year == d.year &&
          r.fecha.month == d.month &&
          r.fecha.day == d.day)
          .length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final auth = context.watch<AuthViewModel>();
    final reservasVm = context.watch<ReservasViewModel>();
    final rutinasVm = context.watch<RutinasViewModel>();

    final misReservas = reservasVm.misReservas;
    final proxima = misReservas.isEmpty ? null : misReservas.first;
    final equipoProxima =
    proxima == null ? null : reservasVm.equipo(proxima.equipoId);
    final rutina = rutinasVm.rutinaActual;

    final datos = _porDia(misReservas);
    final maxY = (datos.reduce((a, b) => a > b ? a : b) + 1).toDouble();
    final hoy = DateTime.now();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t.hola(auth.nombre),
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(t.objetivoEs(t.objetivoNombre(rutinasVm.objetivo)),
            style: const TextStyle(color: AppTheme.gold)),
        const SizedBox(height: 24),
        Card(
          color: AppTheme.surface,
          child: ListTile(
            leading: const Icon(Icons.event_available, color: AppTheme.gold),
            title: Text(t.proximaReserva),
            subtitle: Text(
              proxima == null
                  ? t.sinReservasProx
                  : '${equipoProxima?.nombre ?? t.equipoGenerico}\n'
                  '${proxima.fecha.day}/${proxima.fecha.month}/${proxima.fecha.year}'
                  '  ·  ${proxima.horaInicio}:00',
            ),
            isThreeLine: proxima != null,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/reservas'),
          ),
        ),
        Card(
          color: AppTheme.surface,
          child: ListTile(
            leading: const Icon(Icons.fitness_center, color: AppTheme.gold),
            title: Text(t.tuRutina),
            subtitle: Text(
                '${rutina.nombre}\n${t.ejerciciosCount(rutina.ejercicios.length)}'),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/rutinas'),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _Stat(
                valor: '${misReservas.length}',
                etiqueta: t.statReservas,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _Stat(
                valor: '${rutina.ejercicios.length}',
                etiqueta: t.statEjercicios,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(t.graficaTitulo,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Container(
          height: 200,
          padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: BarChart(
            BarChartData(
              maxY: maxY,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    reservedSize: 28,
                    getTitlesWidget: (v, _) => v == v.roundToDouble()
                        ? Text(v.toInt().toString(),
                        style: const TextStyle(fontSize: 11))
                        : const SizedBox.shrink(),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, _) {
                      final d = hoy.add(Duration(days: v.toInt()));
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('${d.day}/${d.month}',
                            style: const TextStyle(fontSize: 10)),
                      );
                    },
                  ),
                ),
              ),
              barGroups: List.generate(
                7,
                    (i) => BarChartGroupData(x: i, barRods: [
                  BarChartRodData(
                    toY: datos[i].toDouble(),
                    color: AppTheme.gold,
                    width: 16,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String valor;
  final String etiqueta;
  const _Stat({required this.valor, required this.etiqueta});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(valor,
              style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.gold)),
          Text(etiqueta),
        ],
      ),
    );
  }
}