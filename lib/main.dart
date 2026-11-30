import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/app_config.dart';
import 'core/router.dart';
import 'core/theme.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'repositories/gym_repository.dart';
import 'services/auth_service.dart';
import 'services/local_db.dart';
import 'services/notificaciones_service.dart';
import 'services/reservas_service.dart';
import 'services/wger_service.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/catalogo_viewmodel.dart';
import 'viewmodels/locale_viewmodel.dart';
import 'viewmodels/perfil_viewmodel.dart';
import 'viewmodels/reservas_viewmodel.dart';
import 'viewmodels/rutinas_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final prefs = await SharedPreferences.getInstance();
  final notificaciones = NotificacionesService();
  await notificaciones.iniciar();
  runApp(WgGymApp(notificaciones: notificaciones, prefs: prefs));
  notificaciones.pedirPermiso();
}

class WgGymApp extends StatelessWidget {
  final NotificacionesService notificaciones;
  final SharedPreferences prefs;
  const WgGymApp({
    super.key,
    required this.notificaciones,
    required this.prefs,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<GymRepository>(create: (_) => GymRepository()),
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<ReservasService>(create: (_) => ReservasService()),
        Provider<LocalDb>(create: (_) => LocalDb()),
        Provider<WgerService>(create: (_) => WgerService()),
        Provider<NotificacionesService>.value(value: notificaciones),
        ChangeNotifierProvider<LocaleViewModel>(
          create: (_) => LocaleViewModel(prefs),
        ),
        ChangeNotifierProvider<PerfilViewModel>(
          create: (_) => PerfilViewModel(),
        ),
        ChangeNotifierProvider<AuthViewModel>(
          create: (ctx) => AuthViewModel(ctx.read<AuthService>()),
        ),
        ChangeNotifierProvider<ReservasViewModel>(
          create: (ctx) => ReservasViewModel(
            ctx.read<GymRepository>(),
            ctx.read<ReservasService>(),
            ctx.read<LocalDb>(),
            ctx.read<NotificacionesService>(),
          ),
        ),
        ChangeNotifierProvider<RutinasViewModel>(
          create: (ctx) => RutinasViewModel(ctx.read<GymRepository>()),
        ),
        ChangeNotifierProvider<CatalogoViewModel>(
          create: (ctx) => CatalogoViewModel(ctx.read<WgerService>()),
        ),
      ],
      child: Consumer<LocaleViewModel>(
        builder: (context, localeVm, _) {
          notificaciones.idioma = localeVm.locale.languageCode;
          return MaterialApp.router(
            title: AppConfig.gymName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark,
            routerConfig: appRouter,
            locale: localeVm.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          );
        },
      ),
    );
  }
}