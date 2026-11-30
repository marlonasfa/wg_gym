import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/app_config.dart';
import '../core/theme.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../repositories/gym_repository.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/reservas_viewmodel.dart';
import '../viewmodels/rutinas_viewmodel.dart';

class CarnetView extends StatelessWidget {
  const CarnetView({super.key});

  static String _numeroSocio(String uid) =>
      (uid.length >= 8 ? uid.substring(0, 8) : uid).toUpperCase();

  static String _fecha(DateTime d) => '${d.day}/${d.month}/${d.year}';

  /// Quita tildes y símbolos para que cualquier lector de QR muestre bien el texto.
  static String _ascii(String s) {
    const de = 'áéíóúÁÉÍÓÚñÑüÜ';
    const a = 'aeiouAEIOUnNuU';
    var r = s;
    for (var i = 0; i < de.length; i++) {
      r = r.replaceAll(de[i], a[i]);
    }
    return r.replaceAll('º', 'o').replaceAll('·', '-');
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final en = Localizations.localeOf(context).languageCode == 'en';
    final auth = context.watch<AuthViewModel>();
    final reservasVm = context.watch<ReservasViewModel>();
    final objetivo = context.watch<RutinasViewModel>().objetivo;
    final rol = context.read<GymRepository>().usuarioActual.rol;

    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final numero = _numeroSocio(uid);
    final ahora = DateTime.now();

    final futuras = reservasVm.misReservas
        .where((r) => DateTime(
        r.fecha.year, r.fecha.month, r.fecha.day, r.horaInicio)
        .isAfter(ahora))
        .toList();
    final proxima = futuras.isEmpty ? null : futuras.first;
    final equipoProxima = proxima == null
        ? ''
        : (reservasVm.equipo(proxima.equipoId)?.nombre ?? '');

    final lineas = <String>[
      en ? 'WORLD GYM - MEMBER CARD' : 'WORLD GYM - CARNET DE SOCIO',
      '${en ? 'Member' : 'Socio'}: ${auth.nombre}',
      '${en ? 'No.' : 'N.'}: $numero',
      '${en ? 'Email' : 'Correo'}: ${auth.correo}',
      '${en ? 'Role' : 'Rol'}: ${t.rolNombre(rol)}',
      '${en ? 'Goal' : 'Objetivo'}: ${t.objetivoNombre(objetivo)}',
      '${en ? 'Active bookings' : 'Reservas activas'}: ${futuras.length}',
      if (proxima != null)
        '${en ? 'Next' : 'Proxima'}: $equipoProxima, ${_fecha(proxima.fecha)} ${proxima.horaInicio}:00',
      '${en ? 'Issued' : 'Emitido'}: ${_fecha(ahora)}',
    ];
    final datos = _ascii(lineas.join('\n'));

    return Scaffold(
      appBar: AppBar(title: Text(t.carnetTitulo)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 360),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.gold, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppConfig.gymName,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(color: AppTheme.gold)),
                const SizedBox(height: 16),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(12),
                  child: QrImageView(
                    data: datos,
                    size: 250,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(auth.nombre,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge),
                Text(auth.correo),
                const SizedBox(height: 12),
                const Divider(),
                _Dato(en ? 'Member No.' : 'N.º de socio', numero),
                _Dato(en ? 'Goal' : 'Objetivo', t.objetivoNombre(objetivo)),
                _Dato(en ? 'Active bookings' : 'Reservas activas',
                    '${futuras.length}'),
                const SizedBox(height: 8),
                Text(t.carnetAyuda,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final String etiqueta;
  final String valor;
  const _Dato(this.etiqueta, this.valor);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(etiqueta, style: const TextStyle(fontSize: 13)),
          Text(valor,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.gold)),
        ],
      ),
    );
  }
}