import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../l10n/app_localizations.dart';
import '../models/reserva.dart';

class NotificacionesService {
  final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();
  bool _listo = false;

  /// Idioma de los textos de la notificación ('es' o 'en').
  String idioma = 'es';

  bool get disponible => !kIsWeb;

  static const _detalles = NotificationDetails(
    android: AndroidNotificationDetails(
      'recordatorios',
      'Recordatorios de reserva',
      channelDescription: 'Avisos antes de tu reserva en el gimnasio',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  Future<void> iniciar() async {
    if (!disponible || _listo) return;
    try {
      tzdata.initializeTimeZones();
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      await _plugin.initialize(const InitializationSettings(android: android));
      _listo = true;
    } catch (e) {
      debugPrint('Error iniciando notificaciones: $e');
    }
  }

  Future<void> pedirPermiso() async {
    if (!_listo) return;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
    } catch (e) {
      debugPrint('Error pidiendo permiso: $e');
    }
  }

  /// Recalcula todos los recordatorios a partir de las reservas del usuario.
  Future<void> sincronizar(
      List<Reserva> mias,
      String Function(String equipoId) nombreEquipo,
      ) async {
    if (!_listo) return;
    try {
      await _plugin.cancelAll();
      final t = lookupAppLocalizations(Locale(idioma));
      final ahora = DateTime.now();

      for (final r in mias) {
        final inicio = DateTime(
            r.fecha.year, r.fecha.month, r.fecha.day, r.horaInicio);
        final aviso = inicio.subtract(const Duration(minutes: 30));
        if (aviso.isBefore(ahora)) continue;

        await _plugin.zonedSchedule(
          r.id.hashCode & 0x7fffffff,
          t.notifTitulo,
          t.notifCuerpo(nombreEquipo(r.equipoId), r.horaInicio),
          tz.TZDateTime.from(aviso, tz.UTC),
          _detalles,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (e) {
      debugPrint('Error programando recordatorios: $e');
    }
  }

  /// Notificación inmediata para demostrar que funcionan.
  Future<void> probar() async {
    if (!_listo) return;
    try {
      final t = lookupAppLocalizations(Locale(idioma));
      await _plugin.show(
        1,
        t.notifTitulo,
        t.notifPruebaCuerpo,
        _detalles,
      );
    } catch (e) {
      debugPrint('Error en notificación de prueba: $e');
    }
  }
}