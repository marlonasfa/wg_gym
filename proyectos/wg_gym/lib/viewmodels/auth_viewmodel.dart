import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _service;
  AuthViewModel(this._service);

  bool cargando = false;

  /// Código de error (se traduce en la vista).
  String? error;

  bool get autenticado => _service.usuario != null;
  String get nombre => _service.usuario?.displayName ?? 'Socio';
  String get correo => _service.usuario?.email ?? '';

  Future<bool> iniciarSesion(String correo, String clave) =>
      _ejecutar(() => _service.iniciarSesion(correo, clave));

  Future<bool> registrar(String nombre, String correo, String clave) =>
      _ejecutar(() => _service.registrar(nombre, correo, clave));

  Future<void> cerrarSesion() async {
    await _service.cerrarSesion();
    notifyListeners();
  }

  Future<bool> _ejecutar(Future<void> Function() accion) async {
    cargando = true;
    error = null;
    notifyListeners();
    try {
      await accion();
      cargando = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      error = _service.codigoError(e);
    } catch (_) {
      error = 'inesperado';
    }
    cargando = false;
    notifyListeners();
    return false;
  }
}