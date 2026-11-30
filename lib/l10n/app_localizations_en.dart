// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get slogan => 'Train. Book. Progress.';

  @override
  String get navInicio => 'Home';

  @override
  String get navReservas => 'Bookings';

  @override
  String get navRutinas => 'Routines';

  @override
  String get navPerfil => 'Profile';

  @override
  String get correo => 'Email';

  @override
  String get contrasena => 'Password';

  @override
  String get ingresar => 'SIGN IN';

  @override
  String get noTienesCuenta => 'No account? Sign up';

  @override
  String get ingresaCorreo => 'Enter your email';

  @override
  String get correoNoValido => 'Invalid email';

  @override
  String get minimo6 => 'At least 6 characters';

  @override
  String get crearCuenta => 'Create account';

  @override
  String get crearCuentaBoton => 'CREATE ACCOUNT';

  @override
  String get nombreCompleto => 'Full name';

  @override
  String get repetirContrasena => 'Repeat password';

  @override
  String get ingresaNombre => 'Enter your name';

  @override
  String get contrasenasNoCoinciden => 'Passwords do not match';

  @override
  String hola(String nombre) {
    return 'Hello, $nombre';
  }

  @override
  String objetivoEs(String objetivo) {
    return 'Goal: $objetivo';
  }

  @override
  String get proximaReserva => 'Next booking';

  @override
  String get sinReservasProx => 'You have no bookings';

  @override
  String get tuRutina => 'Your routine';

  @override
  String ejerciciosCount(int count) {
    return '$count exercises';
  }

  @override
  String get statReservas => 'Bookings';

  @override
  String get statEjercicios => 'Exercises';

  @override
  String get reservar => 'Book';

  @override
  String get nuevaReserva => 'New booking';

  @override
  String get editarReserva => 'Edit booking';

  @override
  String get equipo => 'Equipment';

  @override
  String get equipoGenerico => 'Equipment';

  @override
  String get seleccionaEquipo => 'Select equipment';

  @override
  String get hora => 'Time';

  @override
  String cuposDisponibles(int cupos) {
    return 'Available spots: $cupos';
  }

  @override
  String get sinCupos => 'No spots at this time';

  @override
  String get confirmarReserva => 'CONFIRM BOOKING';

  @override
  String get guardarCambios => 'SAVE CHANGES';

  @override
  String get sinReservasAun => 'You have no bookings yet';

  @override
  String get sinConexion => 'Offline: showing saved data';

  @override
  String get tuObjetivo => 'Your goal';

  @override
  String seriesReps(int series, int reps, String grupo) {
    return '$series sets x $reps reps  ·  $grupo';
  }

  @override
  String equipoLabel(String equipo) {
    return 'Equipment: $equipo';
  }

  @override
  String get explorarCatalogo => 'Browse exercise catalog';

  @override
  String get objetivoTitulo => 'Goal';

  @override
  String get rolTitulo => 'Role';

  @override
  String get cerrarSesion => 'Sign out';

  @override
  String get idioma => 'Language';

  @override
  String get catalogoTitulo => 'Exercise catalog';

  @override
  String get buscarEjercicio => 'Search exercise';

  @override
  String get reintentar => 'RETRY';

  @override
  String get sinResultados => 'No results';

  @override
  String get sinDescripcion => 'No description available';

  @override
  String get errorCatalogo =>
      'Could not load the catalog. Check your connection.';

  @override
  String get objMasa => 'Muscle mass';

  @override
  String get objDefinicion => 'Definition';

  @override
  String get objFuerza => 'Strength';

  @override
  String get objResistencia => 'Endurance';

  @override
  String get grPecho => 'Chest';

  @override
  String get grEspalda => 'Back';

  @override
  String get grPiernas => 'Legs';

  @override
  String get grHombros => 'Shoulders';

  @override
  String get grBrazos => 'Arms';

  @override
  String get grCore => 'Core';

  @override
  String get grCardio => 'Cardio';

  @override
  String get rolCliente => 'Member';

  @override
  String get rolAdmin => 'Administrator';

  @override
  String errSinCupos(String equipo, int hora) {
    return 'No spots for $equipo at $hora:00';
  }

  @override
  String errYaTiene(int hora) {
    return 'You already have a booking at $hora:00 that day';
  }

  @override
  String errGuardar(String detalle) {
    return 'Could not save: $detalle';
  }

  @override
  String errActualizar(String detalle) {
    return 'Could not update: $detalle';
  }

  @override
  String errCancelar(String detalle) {
    return 'Could not cancel: $detalle';
  }

  @override
  String errCargar(String detalle) {
    return 'Could not load bookings: $detalle';
  }

  @override
  String get errCredenciales => 'Incorrect email or password';

  @override
  String get errEmailEnUso => 'That email is already registered';

  @override
  String get errClaveDebil => 'The password is too weak';

  @override
  String get errEmailInvalido => 'Invalid email';

  @override
  String get errSinRed => 'No internet connection';

  @override
  String get errInesperado => 'An unexpected error occurred';

  @override
  String errAuthOtro(String codigo) {
    return 'Error: $codigo';
  }

  @override
  String get notifTitulo => 'Booking reminder';

  @override
  String notifCuerpo(String equipo, int hora) {
    return '$equipo at $hora:00. See you there!';
  }

  @override
  String get notifPruebaCuerpo => 'Notifications are working correctly';

  @override
  String get probarNotif => 'Test notification';

  @override
  String get carnetTitulo => 'Member card';

  @override
  String get carnetAyuda =>
      'Show this QR code at reception to log your attendance';

  @override
  String get fotoCamara => 'Take photo';

  @override
  String get fotoGaleria => 'Choose from gallery';

  @override
  String get fotoQuitar => 'Remove photo';

  @override
  String get graficaTitulo => 'Your bookings for the next 7 days';
}
