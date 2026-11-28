import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get usuario => _auth.currentUser;

  Stream<User?> get cambios => _auth.authStateChanges();

  Future<void> iniciarSesion(String correo, String clave) =>
      _auth.signInWithEmailAndPassword(email: correo, password: clave);

  Future<void> registrar(String nombre, String correo, String clave) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: correo, password: clave);
    await cred.user?.updateDisplayName(nombre);
    await cred.user?.reload();
  }

  Future<void> cerrarSesion() => _auth.signOut();

  /// Devuelve un código; la vista lo traduce al idioma activo.
  String codigoError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'credenciales';
      case 'email-already-in-use':
        return 'emailEnUso';
      case 'weak-password':
        return 'claveDebil';
      case 'invalid-email':
        return 'emailInvalido';
      case 'network-request-failed':
        return 'sinRed';
      default:
        return 'otro:${e.code}';
    }
  }
}