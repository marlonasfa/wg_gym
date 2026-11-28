import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/app_config.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/auth_viewmodel.dart';

class CarnetView extends StatelessWidget {
  const CarnetView({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final auth = context.watch<AuthViewModel>();
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final datos = 'WG|$uid|${auth.nombre}|${auth.correo}';

    return Scaffold(
      appBar: AppBar(title: Text(t.carnetTitulo)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 360),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.gold, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppConfig.gymName,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(color: AppTheme.gold)),
                const SizedBox(height: 16),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(12),
                  child: QrImageView(
                    data: datos,
                    size: 220,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(auth.nombre,
                    style: Theme.of(context).textTheme.titleLarge),
                Text(auth.correo),
                const SizedBox(height: 8),
                Text(t.carnetAyuda,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}