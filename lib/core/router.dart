import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import '../views/login_view.dart';
import '../views/registro_view.dart';
import '../views/catalogo_view.dart';
import '../views/carnet_view.dart';
import '../views/home_shell.dart';
import '../views/dashboard_view.dart';
import '../views/reservas_view.dart';
import '../views/rutinas_view.dart';
import '../views/perfil_view.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  redirect: (context, state) {
    final logueado = FirebaseAuth.instance.currentUser != null;
    final enAuth = state.matchedLocation == '/login' ||
        state.matchedLocation == '/registro';
    if (!logueado && !enAuth) return '/login';
    if (logueado && enAuth) return '/inicio';
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (_, _) => const LoginView()),
    GoRoute(path: '/registro', builder: (_, _) => const RegistroView()),
    GoRoute(path: '/catalogo', builder: (_, _) => const CatalogoView()),
    GoRoute(path: '/carnet', builder: (_, _) => const CarnetView()),
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => HomeShell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/inicio', builder: (_, _) => const DashboardView()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/reservas', builder: (_, _) => const ReservasView()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/rutinas', builder: (_, _) => const RutinasView()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/perfil', builder: (_, _) => const PerfilView()),
        ]),
      ],
    ),
  ],
);