import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/app_config.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/auth_viewmodel.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _clave = TextEditingController();

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    final t = AppLocalizations.of(context);
    final vm = context.read<AuthViewModel>();
    final ok = await vm.iniciarSesion(_correo.text.trim(), _clave.text);
    if (!mounted) return;
    if (ok) {
      context.go('/inicio');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
            vm.error == null ? t.errInesperado : t.mensajeAuth(vm.error!)),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final cargando = context.watch<AuthViewModel>().cargando;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Image.asset('assets/images/logo.jpeg', height: 160),
                    const SizedBox(height: 16),
                    Text(AppConfig.gymName,
                        style: Theme.of(context).textTheme.headlineMedium),
                    Text(t.slogan),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _correo,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: t.correo,
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      validator: (v) {
                        final x = v?.trim() ?? '';
                        if (x.isEmpty) return t.ingresaCorreo;
                        final ok =
                        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(x);
                        return ok ? null : t.correoNoValido;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _clave,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: t.contrasena,
                        prefixIcon: const Icon(Icons.lock_outline),
                      ),
                      validator: (v) =>
                      (v == null || v.length < 6) ? t.minimo6 : null,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: cargando ? null : _enviar,
                      child: cargando
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : Text(t.ingresar),
                    ),
                    TextButton(
                      onPressed: () => context.go('/registro'),
                      child: Text(t.noTienesCuenta),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}