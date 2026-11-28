import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/traducciones.dart';
import '../l10n/app_localizations.dart';
import '../repositories/gym_repository.dart';
import '../services/notificaciones_service.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/locale_viewmodel.dart';
import '../viewmodels/perfil_viewmodel.dart';
import '../viewmodels/rutinas_viewmodel.dart';

class PerfilView extends StatelessWidget {
  const PerfilView({super.key});

  void _elegirOrigen(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vm = context.read<PerfilViewModel>();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            if (!kIsWeb)
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(t.fotoCamara),
                onTap: () {
                  Navigator.pop(ctx);
                  vm.elegirFoto(ImageSource.camera);
                },
              ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(t.fotoGaleria),
              onTap: () {
                Navigator.pop(ctx);
                vm.elegirFoto(ImageSource.gallery);
              },
            ),
            if (vm.fotoBytes != null)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: Text(t.fotoQuitar),
                onTap: () {
                  Navigator.pop(ctx);
                  vm.quitarFoto();
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final usuario = context.read<GymRepository>().usuarioActual;
    final objetivo = context.watch<RutinasViewModel>().objetivo;
    final auth = context.watch<AuthViewModel>();
    final localeVm = context.watch<LocaleViewModel>();
    final foto = context.watch<PerfilViewModel>().fotoBytes;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Center(
          child: GestureDetector(
            onTap: () => _elegirOrigen(context),
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 52,
                  backgroundColor: AppTheme.gold,
                  backgroundImage: foto == null ? null : MemoryImage(foto),
                  child: foto == null
                      ? const Icon(Icons.person,
                      size: 56, color: AppTheme.black)
                      : null,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: AppTheme.surface,
                    child: const Icon(Icons.edit,
                        size: 16, color: AppTheme.gold),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(auth.nombre,
              style: Theme.of(context).textTheme.headlineSmall),
        ),
        Center(child: Text(auth.correo)),
        const SizedBox(height: 24),
        Card(
          color: AppTheme.surface,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.flag, color: AppTheme.gold),
                title: Text(t.objetivoTitulo),
                subtitle: Text(t.objetivoNombre(objetivo)),
              ),
              ListTile(
                leading: const Icon(Icons.badge, color: AppTheme.gold),
                title: Text(t.rolTitulo),
                subtitle: Text(t.rolNombre(usuario.rol)),
              ),
              ListTile(
                leading: const Icon(Icons.qr_code, color: AppTheme.gold),
                title: Text(t.carnetTitulo),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/carnet'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(t.idioma, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'es', label: Text('Español')),
            ButtonSegment(value: 'en', label: Text('English')),
          ],
          selected: {localeVm.locale.languageCode},
          onSelectionChanged: (s) => localeVm.cambiar(Locale(s.first)),
        ),
        const SizedBox(height: 24),
        if (!kIsWeb) ...[
          OutlinedButton.icon(
            icon: const Icon(Icons.notifications_active_outlined),
            label: Text(t.probarNotif),
            onPressed: () => context.read<NotificacionesService>().probar(),
          ),
          const SizedBox(height: 12),
        ],
        OutlinedButton.icon(
          icon: const Icon(Icons.logout),
          label: Text(t.cerrarSesion),
          onPressed: () async {
            await context.read<AuthViewModel>().cerrarSesion();
            if (context.mounted) context.go('/login');
          },
        ),
      ],
    );
  }
}