import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/auth_viewmodel.dart';

class RegistroView extends StatefulWidget {
  const RegistroView({super.key});

  @override
  State<RegistroView> createState() => _RegistroViewState();
}

class _RegistroViewState extends State<RegistroView> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  final _clave2 = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _clave.dispose();
    _clave2.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    final t = AppLocalizations.of(context);
    final vm = context.read<AuthViewModel>();
    final ok = await vm.registrar(
        _nombre.text.trim(), _correo.text.trim(), _clave.text);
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
      appBar: AppBar(
        title: Text(t.crearCuenta),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nombre,
                    decoration: InputDecoration(
                      labelText: t.nombreCompleto,
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    validator: (v) => (v == null || v.trim().length < 3)
                        ? t.ingresaNombre
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _correo,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: t.correo,
                      prefixIcon: const Icon(Icons.email_outlined),
                    ),
                    validator: (v) {
                      final x = v?.trim() ?? '';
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
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _clave2,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: t.repetirContrasena,
                      prefixIcon: const Icon(Icons.lock_outline),
                    ),
                    validator: (v) =>
                    v != _clave.text ? t.contrasenasNoCoinciden : null,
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
                        : Text(t.crearCuentaBoton),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}