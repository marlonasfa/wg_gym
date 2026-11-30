// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get slogan => 'Entrena. Reserva. Progresa.';

  @override
  String get navInicio => 'Inicio';

  @override
  String get navReservas => 'Reservas';

  @override
  String get navRutinas => 'Rutinas';

  @override
  String get navPerfil => 'Perfil';

  @override
  String get correo => 'Correo';

  @override
  String get contrasena => 'Contraseña';

  @override
  String get ingresar => 'INGRESAR';

  @override
  String get noTienesCuenta => '¿No tienes cuenta? Regístrate';

  @override
  String get ingresaCorreo => 'Ingresa tu correo';

  @override
  String get correoNoValido => 'Correo no válido';

  @override
  String get minimo6 => 'Mínimo 6 caracteres';

  @override
  String get crearCuenta => 'Crear cuenta';

  @override
  String get crearCuentaBoton => 'CREAR CUENTA';

  @override
  String get nombreCompleto => 'Nombre completo';

  @override
  String get repetirContrasena => 'Repetir contraseña';

  @override
  String get ingresaNombre => 'Ingresa tu nombre';

  @override
  String get contrasenasNoCoinciden => 'Las contraseñas no coinciden';

  @override
  String hola(String nombre) {
    return 'Hola, $nombre';
  }

  @override
  String objetivoEs(String objetivo) {
    return 'Objetivo: $objetivo';
  }

  @override
  String get proximaReserva => 'Próxima reserva';

  @override
  String get sinReservasProx => 'No tienes reservas';

  @override
  String get tuRutina => 'Tu rutina';

  @override
  String ejerciciosCount(int count) {
    return '$count ejercicios';
  }

  @override
  String get statReservas => 'Reservas';

  @override
  String get statEjercicios => 'Ejercicios';

  @override
  String get reservar => 'Reservar';

  @override
  String get nuevaReserva => 'Nueva reserva';

  @override
  String get editarReserva => 'Editar reserva';

  @override
  String get equipo => 'Equipo';

  @override
  String get equipoGenerico => 'Equipo';

  @override
  String get seleccionaEquipo => 'Selecciona un equipo';

  @override
  String get hora => 'Hora';

  @override
  String cuposDisponibles(int cupos) {
    return 'Cupos disponibles: $cupos';
  }

  @override
  String get sinCupos => 'Sin cupos en este horario';

  @override
  String get confirmarReserva => 'CONFIRMAR RESERVA';

  @override
  String get guardarCambios => 'GUARDAR CAMBIOS';

  @override
  String get sinReservasAun => 'Aún no tienes reservas';

  @override
  String get sinConexion => 'Sin conexión: mostrando datos guardados';

  @override
  String get tuObjetivo => 'Tu objetivo';

  @override
  String seriesReps(int series, int reps, String grupo) {
    return '$series series x $reps reps  ·  $grupo';
  }

  @override
  String equipoLabel(String equipo) {
    return 'Equipo: $equipo';
  }

  @override
  String get explorarCatalogo => 'Explorar catálogo de ejercicios';

  @override
  String get objetivoTitulo => 'Objetivo';

  @override
  String get rolTitulo => 'Rol';

  @override
  String get cerrarSesion => 'Cerrar sesión';

  @override
  String get idioma => 'Idioma';

  @override
  String get catalogoTitulo => 'Catálogo de ejercicios';

  @override
  String get buscarEjercicio => 'Buscar ejercicio';

  @override
  String get reintentar => 'REINTENTAR';

  @override
  String get sinResultados => 'Sin resultados';

  @override
  String get sinDescripcion => 'Sin descripción disponible';

  @override
  String get errorCatalogo =>
      'No se pudo cargar el catálogo. Revisa tu conexión.';

  @override
  String get objMasa => 'Masa muscular';

  @override
  String get objDefinicion => 'Definición';

  @override
  String get objFuerza => 'Fuerza';

  @override
  String get objResistencia => 'Resistencia';

  @override
  String get grPecho => 'Pecho';

  @override
  String get grEspalda => 'Espalda';

  @override
  String get grPiernas => 'Piernas';

  @override
  String get grHombros => 'Hombros';

  @override
  String get grBrazos => 'Brazos';

  @override
  String get grCore => 'Core';

  @override
  String get grCardio => 'Cardio';

  @override
  String get rolCliente => 'Cliente';

  @override
  String get rolAdmin => 'Administrador';

  @override
  String errSinCupos(String equipo, int hora) {
    return 'No hay cupos para $equipo a las $hora:00';
  }

  @override
  String errYaTiene(int hora) {
    return 'Ya tienes una reserva a las $hora:00 ese día';
  }

  @override
  String errGuardar(String detalle) {
    return 'No se pudo guardar: $detalle';
  }

  @override
  String errActualizar(String detalle) {
    return 'No se pudo actualizar: $detalle';
  }

  @override
  String errCancelar(String detalle) {
    return 'No se pudo cancelar: $detalle';
  }

  @override
  String errCargar(String detalle) {
    return 'No se pudieron cargar las reservas: $detalle';
  }

  @override
  String get errCredenciales => 'Correo o contraseña incorrectos';

  @override
  String get errEmailEnUso => 'Ese correo ya está registrado';

  @override
  String get errClaveDebil => 'La contraseña es muy débil';

  @override
  String get errEmailInvalido => 'Correo no válido';

  @override
  String get errSinRed => 'Sin conexión a internet';

  @override
  String get errInesperado => 'Ocurrió un error inesperado';

  @override
  String errAuthOtro(String codigo) {
    return 'Error: $codigo';
  }

  @override
  String get notifTitulo => 'Recordatorio de reserva';

  @override
  String notifCuerpo(String equipo, int hora) {
    return '$equipo a las $hora:00. ¡Te esperamos!';
  }

  @override
  String get notifPruebaCuerpo => 'Las notificaciones funcionan correctamente';

  @override
  String get probarNotif => 'Probar notificación';

  @override
  String get carnetTitulo => 'Carnet de socio';

  @override
  String get carnetAyuda =>
      'Muestra este código QR en recepción para registrar tu asistencia';

  @override
  String get fotoCamara => 'Tomar foto';

  @override
  String get fotoGaleria => 'Elegir de la galería';

  @override
  String get fotoQuitar => 'Quitar foto';

  @override
  String get graficaTitulo => 'Tus reservas de los próximos 7 días';
}
