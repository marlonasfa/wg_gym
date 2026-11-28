import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @slogan.
  ///
  /// In es, this message translates to:
  /// **'Entrena. Reserva. Progresa.'**
  String get slogan;

  /// No description provided for @navInicio.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navInicio;

  /// No description provided for @navReservas.
  ///
  /// In es, this message translates to:
  /// **'Reservas'**
  String get navReservas;

  /// No description provided for @navRutinas.
  ///
  /// In es, this message translates to:
  /// **'Rutinas'**
  String get navRutinas;

  /// No description provided for @navPerfil.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get navPerfil;

  /// No description provided for @correo.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get correo;

  /// No description provided for @contrasena.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get contrasena;

  /// No description provided for @ingresar.
  ///
  /// In es, this message translates to:
  /// **'INGRESAR'**
  String get ingresar;

  /// No description provided for @noTienesCuenta.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Regístrate'**
  String get noTienesCuenta;

  /// No description provided for @ingresaCorreo.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu correo'**
  String get ingresaCorreo;

  /// No description provided for @correoNoValido.
  ///
  /// In es, this message translates to:
  /// **'Correo no válido'**
  String get correoNoValido;

  /// No description provided for @minimo6.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get minimo6;

  /// No description provided for @crearCuenta.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get crearCuenta;

  /// No description provided for @crearCuentaBoton.
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get crearCuentaBoton;

  /// No description provided for @nombreCompleto.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get nombreCompleto;

  /// No description provided for @repetirContrasena.
  ///
  /// In es, this message translates to:
  /// **'Repetir contraseña'**
  String get repetirContrasena;

  /// No description provided for @ingresaNombre.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get ingresaNombre;

  /// No description provided for @contrasenasNoCoinciden.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get contrasenasNoCoinciden;

  /// No description provided for @hola.
  ///
  /// In es, this message translates to:
  /// **'Hola, {nombre}'**
  String hola(String nombre);

  /// No description provided for @objetivoEs.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {objetivo}'**
  String objetivoEs(String objetivo);

  /// No description provided for @proximaReserva.
  ///
  /// In es, this message translates to:
  /// **'Próxima reserva'**
  String get proximaReserva;

  /// No description provided for @sinReservasProx.
  ///
  /// In es, this message translates to:
  /// **'No tienes reservas'**
  String get sinReservasProx;

  /// No description provided for @tuRutina.
  ///
  /// In es, this message translates to:
  /// **'Tu rutina'**
  String get tuRutina;

  /// No description provided for @ejerciciosCount.
  ///
  /// In es, this message translates to:
  /// **'{count} ejercicios'**
  String ejerciciosCount(int count);

  /// No description provided for @statReservas.
  ///
  /// In es, this message translates to:
  /// **'Reservas'**
  String get statReservas;

  /// No description provided for @statEjercicios.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get statEjercicios;

  /// No description provided for @reservar.
  ///
  /// In es, this message translates to:
  /// **'Reservar'**
  String get reservar;

  /// No description provided for @nuevaReserva.
  ///
  /// In es, this message translates to:
  /// **'Nueva reserva'**
  String get nuevaReserva;

  /// No description provided for @editarReserva.
  ///
  /// In es, this message translates to:
  /// **'Editar reserva'**
  String get editarReserva;

  /// No description provided for @equipo.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get equipo;

  /// No description provided for @equipoGenerico.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get equipoGenerico;

  /// No description provided for @seleccionaEquipo.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un equipo'**
  String get seleccionaEquipo;

  /// No description provided for @hora.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get hora;

  /// No description provided for @cuposDisponibles.
  ///
  /// In es, this message translates to:
  /// **'Cupos disponibles: {cupos}'**
  String cuposDisponibles(int cupos);

  /// No description provided for @sinCupos.
  ///
  /// In es, this message translates to:
  /// **'Sin cupos en este horario'**
  String get sinCupos;

  /// No description provided for @confirmarReserva.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR RESERVA'**
  String get confirmarReserva;

  /// No description provided for @guardarCambios.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR CAMBIOS'**
  String get guardarCambios;

  /// No description provided for @sinReservasAun.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes reservas'**
  String get sinReservasAun;

  /// No description provided for @sinConexion.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión: mostrando datos guardados'**
  String get sinConexion;

  /// No description provided for @tuObjetivo.
  ///
  /// In es, this message translates to:
  /// **'Tu objetivo'**
  String get tuObjetivo;

  /// No description provided for @seriesReps.
  ///
  /// In es, this message translates to:
  /// **'{series} series x {reps} reps  ·  {grupo}'**
  String seriesReps(int series, int reps, String grupo);

  /// No description provided for @equipoLabel.
  ///
  /// In es, this message translates to:
  /// **'Equipo: {equipo}'**
  String equipoLabel(String equipo);

  /// No description provided for @explorarCatalogo.
  ///
  /// In es, this message translates to:
  /// **'Explorar catálogo de ejercicios'**
  String get explorarCatalogo;

  /// No description provided for @objetivoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get objetivoTitulo;

  /// No description provided for @rolTitulo.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get rolTitulo;

  /// No description provided for @cerrarSesion.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get cerrarSesion;

  /// No description provided for @idioma.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get idioma;

  /// No description provided for @catalogoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Catálogo de ejercicios'**
  String get catalogoTitulo;

  /// No description provided for @buscarEjercicio.
  ///
  /// In es, this message translates to:
  /// **'Buscar ejercicio'**
  String get buscarEjercicio;

  /// No description provided for @reintentar.
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get reintentar;

  /// No description provided for @sinResultados.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get sinResultados;

  /// No description provided for @sinDescripcion.
  ///
  /// In es, this message translates to:
  /// **'Sin descripción disponible'**
  String get sinDescripcion;

  /// No description provided for @errorCatalogo.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el catálogo. Revisa tu conexión.'**
  String get errorCatalogo;

  /// No description provided for @objMasa.
  ///
  /// In es, this message translates to:
  /// **'Masa muscular'**
  String get objMasa;

  /// No description provided for @objDefinicion.
  ///
  /// In es, this message translates to:
  /// **'Definición'**
  String get objDefinicion;

  /// No description provided for @objFuerza.
  ///
  /// In es, this message translates to:
  /// **'Fuerza'**
  String get objFuerza;

  /// No description provided for @objResistencia.
  ///
  /// In es, this message translates to:
  /// **'Resistencia'**
  String get objResistencia;

  /// No description provided for @grPecho.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get grPecho;

  /// No description provided for @grEspalda.
  ///
  /// In es, this message translates to:
  /// **'Espalda'**
  String get grEspalda;

  /// No description provided for @grPiernas.
  ///
  /// In es, this message translates to:
  /// **'Piernas'**
  String get grPiernas;

  /// No description provided for @grHombros.
  ///
  /// In es, this message translates to:
  /// **'Hombros'**
  String get grHombros;

  /// No description provided for @grBrazos.
  ///
  /// In es, this message translates to:
  /// **'Brazos'**
  String get grBrazos;

  /// No description provided for @grCore.
  ///
  /// In es, this message translates to:
  /// **'Core'**
  String get grCore;

  /// No description provided for @grCardio.
  ///
  /// In es, this message translates to:
  /// **'Cardio'**
  String get grCardio;

  /// No description provided for @rolCliente.
  ///
  /// In es, this message translates to:
  /// **'Cliente'**
  String get rolCliente;

  /// No description provided for @rolAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get rolAdmin;

  /// No description provided for @errSinCupos.
  ///
  /// In es, this message translates to:
  /// **'No hay cupos para {equipo} a las {hora}:00'**
  String errSinCupos(String equipo, int hora);

  /// No description provided for @errYaTiene.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una reserva a las {hora}:00 ese día'**
  String errYaTiene(int hora);

  /// No description provided for @errGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar: {detalle}'**
  String errGuardar(String detalle);

  /// No description provided for @errActualizar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar: {detalle}'**
  String errActualizar(String detalle);

  /// No description provided for @errCancelar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cancelar: {detalle}'**
  String errCancelar(String detalle);

  /// No description provided for @errCargar.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las reservas: {detalle}'**
  String errCargar(String detalle);

  /// No description provided for @errCredenciales.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos'**
  String get errCredenciales;

  /// No description provided for @errEmailEnUso.
  ///
  /// In es, this message translates to:
  /// **'Ese correo ya está registrado'**
  String get errEmailEnUso;

  /// No description provided for @errClaveDebil.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es muy débil'**
  String get errClaveDebil;

  /// No description provided for @errEmailInvalido.
  ///
  /// In es, this message translates to:
  /// **'Correo no válido'**
  String get errEmailInvalido;

  /// No description provided for @errSinRed.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet'**
  String get errSinRed;

  /// No description provided for @errInesperado.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado'**
  String get errInesperado;

  /// No description provided for @errAuthOtro.
  ///
  /// In es, this message translates to:
  /// **'Error: {codigo}'**
  String errAuthOtro(String codigo);

  /// No description provided for @notifTitulo.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio de reserva'**
  String get notifTitulo;

  /// No description provided for @notifCuerpo.
  ///
  /// In es, this message translates to:
  /// **'{equipo} a las {hora}:00. ¡Te esperamos!'**
  String notifCuerpo(String equipo, int hora);

  /// No description provided for @notifPruebaCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Las notificaciones funcionan correctamente'**
  String get notifPruebaCuerpo;

  /// No description provided for @probarNotif.
  ///
  /// In es, this message translates to:
  /// **'Probar notificación'**
  String get probarNotif;

  /// No description provided for @carnetTitulo.
  ///
  /// In es, this message translates to:
  /// **'Carnet de socio'**
  String get carnetTitulo;

  /// No description provided for @carnetAyuda.
  ///
  /// In es, this message translates to:
  /// **'Muestra este código QR en recepción para registrar tu asistencia'**
  String get carnetAyuda;

  /// No description provided for @fotoCamara.
  ///
  /// In es, this message translates to:
  /// **'Tomar foto'**
  String get fotoCamara;

  /// No description provided for @fotoGaleria.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get fotoGaleria;

  /// No description provided for @fotoQuitar.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get fotoQuitar;

  /// No description provided for @graficaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tus reservas de los próximos 7 días'**
  String get graficaTitulo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
