import '../l10n/app_localizations.dart';
import '../models/equipo.dart';
import '../models/usuario.dart';
import '../viewmodels/reservas_viewmodel.dart';

extension TraduccionesX on AppLocalizations {
  String objetivoNombre(Objetivo o) {
    switch (o) {
      case Objetivo.masaMuscular:
        return objMasa;
      case Objetivo.definicion:
        return objDefinicion;
      case Objetivo.fuerza:
        return objFuerza;
      case Objetivo.resistencia:
        return objResistencia;
    }
  }

  String grupoNombre(GrupoMuscular g) {
    switch (g) {
      case GrupoMuscular.pecho:
        return grPecho;
      case GrupoMuscular.espalda:
        return grEspalda;
      case GrupoMuscular.piernas:
        return grPiernas;
      case GrupoMuscular.hombros:
        return grHombros;
      case GrupoMuscular.brazos:
        return grBrazos;
      case GrupoMuscular.core:
        return grCore;
      case GrupoMuscular.cardio:
        return grCardio;
    }
  }

  String rolNombre(Rol r) =>
      r == Rol.cliente ? rolCliente : rolAdmin;

  String mensajeReserva(ErrorReserva e) {
    switch (e.tipo) {
      case TipoError.sinCupos:
        return errSinCupos(e.equipo, e.hora);
      case TipoError.yaTiene:
        return errYaTiene(e.hora);
      case TipoError.guardar:
        return errGuardar(e.detalle);
      case TipoError.actualizar:
        return errActualizar(e.detalle);
      case TipoError.cancelar:
        return errCancelar(e.detalle);
      case TipoError.cargar:
        return errCargar(e.detalle);
    }
  }

  String mensajeAuth(String codigo) {
    switch (codigo) {
      case 'credenciales':
        return errCredenciales;
      case 'emailEnUso':
        return errEmailEnUso;
      case 'claveDebil':
        return errClaveDebil;
      case 'emailInvalido':
        return errEmailInvalido;
      case 'sinRed':
        return errSinRed;
      case 'inesperado':
        return errInesperado;
      default:
        return errAuthOtro(codigo.replaceFirst('otro:', ''));
    }
  }
}