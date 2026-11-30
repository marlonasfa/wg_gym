import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../models/equipo.dart';
import '../models/reserva.dart';
import '../viewmodels/reservas_viewmodel.dart';

class ReservasView extends StatelessWidget {
  const ReservasView({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vm = context.watch<ReservasViewModel>();
    final reservas = vm.misReservas;

    return Scaffold(
      body: Column(
        children: [
          if (vm.sinConexion)
            Container(
              width: double.infinity,
              color: Colors.orange.shade800,
              padding: const EdgeInsets.all(8),
              child: Text(
                t.sinConexion,
                textAlign: TextAlign.center,
              ),
            ),
          Expanded(child: _contenido(context, t, vm, reservas)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.gold,
        foregroundColor: AppTheme.black,
        icon: const Icon(Icons.add),
        label: Text(t.reservar),
        onPressed: () => _abrirFormulario(context),
      ),
    );
  }

  Widget _contenido(BuildContext context, AppLocalizations t,
      ReservasViewModel vm, List<Reserva> reservas) {
    if (vm.cargando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.error != null && reservas.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(t.mensajeReserva(vm.error!),
              textAlign: TextAlign.center),
        ),
      );
    }
    if (reservas.isEmpty) {
      return Center(child: Text(t.sinReservasAun));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reservas.length,
      itemBuilder: (_, i) {
        final r = reservas[i];
        final eq = vm.equipo(r.equipoId);
        return Card(
          color: AppTheme.surface,
          child: ListTile(
            leading: const Icon(Icons.fitness_center, color: AppTheme.gold),
            title: Text(eq?.nombre ?? t.equipoGenerico),
            subtitle: Text(
              '${r.fecha.day}/${r.fecha.month}/${r.fecha.year}  '
                  '·  ${r.horaInicio}:00 - ${r.horaInicio + 1}:00',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _abrirFormulario(context, editar: r),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => vm.cancelar(r.id),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _abrirFormulario(BuildContext context, {Reserva? editar}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<ReservasViewModel>(),
        child: _FormularioReserva(editar: editar),
      ),
    );
  }
}

class _FormularioReserva extends StatefulWidget {
  final Reserva? editar;
  const _FormularioReserva({this.editar});

  @override
  State<_FormularioReserva> createState() => _FormularioReservaState();
}

class _FormularioReservaState extends State<_FormularioReserva> {
  Equipo? _equipo;
  late DateTime _fecha;
  late int _hora;
  String? _mensaje;
  bool _guardando = false;

  static DateTime _soloDia(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Primer día reservable: hoy, o mañana si ya pasaron las 21:00.
  DateTime get _primerDia {
    final ahora = DateTime.now();
    final hoy = _soloDia(ahora);
    return ahora.hour >= 21 ? hoy.add(const Duration(days: 1)) : hoy;
  }

  /// Horas de inicio permitidas (6 a 21). Si es hoy, solo las que faltan.
  List<int> get _horas {
    final todas = List.generate(16, (i) => i + 6);
    final ahora = DateTime.now();
    if (_soloDia(_fecha) == _soloDia(ahora)) {
      return todas.where((h) => h > ahora.hour).toList();
    }
    return todas;
  }

  void _ajustarHora() {
    var horas = _horas;
    if (horas.isEmpty) {
      _fecha = _primerDia;
      horas = _horas;
    }
    if (!horas.contains(_hora)) _hora = horas.first;
  }

  @override
  void initState() {
    super.initState();
    final e = widget.editar;
    final primero = _primerDia;
    _fecha = (e != null && !e.fecha.isBefore(primero)) ? e.fecha : primero;
    _hora = e?.horaInicio ?? 18;
    _ajustarHora();
    if (e != null) {
      _equipo = context.read<ReservasViewModel>().equipo(e.equipoId);
    }
  }

  Future<void> _confirmar() async {
    final t = AppLocalizations.of(context);
    if (_equipo == null) {
      setState(() => _mensaje = t.seleccionaEquipo);
      return;
    }
    final vm = context.read<ReservasViewModel>();
    setState(() {
      _guardando = true;
      _mensaje = null;
    });

    final ok = widget.editar == null
        ? await vm.reservar(equipo: _equipo!, fecha: _fecha, hora: _hora)
        : await vm.editar(
        original: widget.editar!,
        equipo: _equipo!,
        fecha: _fecha,
        hora: _hora);

    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
    } else {
      setState(() {
        _guardando = false;
        _mensaje = vm.error == null
            ? t.errInesperado
            : t.mensajeReserva(vm.error!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vm = context.watch<ReservasViewModel>();
    final cupos = _equipo == null
        ? null
        : vm.cuposDisponibles(_equipo!, _fecha, _hora,
        ignorarId: widget.editar?.id);

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.editar == null ? t.nuevaReserva : t.editarReserva,
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          DropdownButtonFormField<Equipo>(
            initialValue: _equipo,
            hint: Text(t.seleccionaEquipo),
            decoration: InputDecoration(labelText: t.equipo),
            items: vm.equipos
                .map((e) => DropdownMenuItem(
              value: e,
              child:
              Text('${e.nombre} (${t.grupoNombre(e.grupo)})'),
            ))
                .toList(),
            onChanged: (v) => setState(() {
              _equipo = v;
              _mensaje = null;
            }),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            icon: const Icon(Icons.calendar_today),
            label: Text('${_fecha.day}/${_fecha.month}/${_fecha.year}'),
            onPressed: () async {
              final primero = _primerDia;
              final f = await showDatePicker(
                context: context,
                initialDate: _fecha,
                firstDate: primero,
                lastDate: primero.add(const Duration(days: 30)),
              );
              if (f != null) {
                setState(() {
                  _fecha = _soloDia(f);
                  _ajustarHora();
                });
              }
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            key: ValueKey(_fecha),
            initialValue: _hora,
            decoration: InputDecoration(labelText: t.hora),
            items: _horas
                .map((h) =>
                DropdownMenuItem(value: h, child: Text('$h:00')))
                .toList(),
            onChanged: (v) => setState(() => _hora = v ?? _hora),
          ),
          if (cupos != null) ...[
            const SizedBox(height: 12),
            Text(
              cupos > 0 ? t.cuposDisponibles(cupos) : t.sinCupos,
              style: TextStyle(
                  color: cupos > 0 ? AppTheme.gold : Colors.redAccent),
            ),
          ],
          if (_mensaje != null) ...[
            const SizedBox(height: 12),
            Text(_mensaje!,
                style: const TextStyle(color: Colors.redAccent)),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _guardando ? null : _confirmar,
            child: _guardando
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : Text(widget.editar == null
                ? t.confirmarReserva
                : t.guardarCambios),
          ),
        ],
      ),
    );
  }
}