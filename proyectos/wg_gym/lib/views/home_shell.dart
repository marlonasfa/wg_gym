import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/app_config.dart';
import '../l10n/app_localizations.dart';

class HomeShell extends StatelessWidget {
  final StatefulNavigationShell shell;
  const HomeShell({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(AppConfig.gymName)),
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.home_outlined), label: t.navInicio),
          NavigationDestination(
              icon: const Icon(Icons.event_available), label: t.navReservas),
          NavigationDestination(
              icon: const Icon(Icons.fitness_center), label: t.navRutinas),
          NavigationDestination(
              icon: const Icon(Icons.person_outline), label: t.navPerfil),
        ],
      ),
    );
  }
}