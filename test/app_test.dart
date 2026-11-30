import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wg_gym/core/theme.dart';
import 'package:wg_gym/l10n/app_localizations.dart';
import 'package:wg_gym/l10n/app_localizations_en.dart';
import 'package:wg_gym/l10n/app_localizations_es.dart';
import 'package:wg_gym/models/usuario.dart';
import 'package:wg_gym/repositories/gym_repository.dart';

void main() {
  group('GymRepository', () {
    late GymRepository repo;
    setUp(() => repo = GymRepository());

    test('hay 8 equipos disponibles', () {
      expect(repo.obtenerEquipos().length, 8);
    });

    test('equipoPorId devuelve el equipo o null', () {
      expect(repo.equipoPorId('e1')?.nombre, 'Press de banca');
      expect(repo.equipoPorId('no-existe'), isNull);
    });

    test('cada objetivo tiene una rutina con ejercicios', () {
      for (final o in Objetivo.values) {
        final rutina = repo.rutinaPorObjetivo(o);
        expect(rutina.objetivo, o);
        expect(rutina.ejercicios, isNotEmpty);
      }
    });

    test('los ejercicios usan equipos que existen', () {
      for (final rutina in repo.obtenerRutinas()) {
        for (final e in rutina.ejercicios) {
          expect(repo.equipoPorId(e.equipoId), isNotNull,
              reason: 'Equipo ${e.equipoId} no existe');
        }
      }
    });

    test('cambiarObjetivo actualiza el objetivo del usuario', () {
      repo.cambiarObjetivo(Objetivo.fuerza);
      expect(repo.usuarioActual.objetivo, Objetivo.fuerza);
    });
  });

  group('Idiomas', () {
    test('textos en español e inglés', () {
      expect(AppLocalizationsEs().ingresar, 'INGRESAR');
      expect(AppLocalizationsEn().ingresar, 'SIGN IN');
    });

    test('los mensajes con parámetros incluyen el dato', () {
      expect(AppLocalizationsEs().errYaTiene(18), contains('18:00'));
      expect(AppLocalizationsEn().errYaTiene(18), contains('18:00'));
    });
  });

  group('Tema', () {
    test('usa los colores negro y dorado de World Gym', () {
      expect(AppTheme.dark.colorScheme.primary, AppTheme.gold);
      expect(AppTheme.dark.scaffoldBackgroundColor, AppTheme.black);
    });
  });

  testWidgets('el eslogan cambia según el idioma', (tester) async {
    Future<void> montar(Locale locale) => tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) =>
            Scaffold(body: Text(AppLocalizations.of(context).slogan)),
      ),
    ));

    await montar(const Locale('es'));
    expect(find.text('Entrena. Reserva. Progresa.'), findsOneWidget);

    await montar(const Locale('en'));
    await tester.pumpAndSettle();
    expect(find.text('Train. Book. Progress.'), findsOneWidget);
  });
}