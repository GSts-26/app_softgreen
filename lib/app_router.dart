import 'package:go_router/go_router.dart';
import 'package:softgreen/api/firebase.dart';
import 'package:softgreen/vistas/2pantalla_acceso.dart';
import 'package:softgreen/vistas/3pantalla_login.dart';
import 'package:softgreen/vistas/dashboard.dart';
import 'package:softgreen/vistas/Pantalla_inicio.dart';
import 'package:softgreen/vistas/SplashScreen.dart';
import 'package:softgreen/vistas/pantalla_configuracion.dart';
import 'package:softgreen/vistas/pantalla_detalles_sensor.dart';
import 'package:softgreen/vistas/pantalla_horario.dart';
import 'package:softgreen/vistas/pantalla_informes.dart';
import 'package:softgreen/vistas/pantalla_notificaciones.dart';
import 'package:softgreen/vistas/pantalla_perfil.dart';
import 'package:softgreen/vistas/pantalla_reportes.dart';
import 'package:softgreen/vistas/pantalla_sensores.dart';
import 'package:softgreen/vistas/pantallas_sectores.dart';
import 'package:softgreen/vistas/scanner.dart';
import 'package:softgreen/vistas/sectores_detalles.dart';



final GoRouter appRouter = GoRouter(
  navigatorKey: Firebaseinit.navigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/notificaciones',
      builder: (context, state) => const Pantalla_notificaciones(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const Pantalla_login(),
    ),
    GoRoute(
      path: '/access',
      builder: (context, state) => const Pantalla_acceso(),
    ),
    GoRoute(
      path: '/Pantalla_editar',
      builder: (context, state) => const Pantalla_perfil(),
    ),
    GoRoute(
      path: '/reportes',
      builder: (context, state) => const Pantalla_reportes(),
    ),
    GoRoute(
      path: '/informes',
      builder: (context, state) => const Pantalla_informes(),
    ),
    GoRoute(
      path: '/horario',
      builder: (context, state) => const Pantalla_horario(),
    ),
    GoRoute(
      path: '/miembros',
      builder: (context, state) => const Pantalla_perfil(),
    ),
    GoRoute(
      path: '/scanner',
      builder: (context, state) => const ScannerScreen(),
    ),
    GoRoute(
      path: '/sensores',
      builder: (context, state) => const PantallaSensores(),
    ),
    GoRoute(
      path: '/sensor/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '0';
        return PantallaDetallesSensor(sensorId: id);
      },
    ),
    
    // Rutas principales con BottomNavigationBar
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const Pantalla_inicios(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/sectores',
              builder: (context, state) => const SectorScreen(),
            ),
            GoRoute(
              path: '/sectores/:id',
              builder: (context, state) {
                final id = int.tryParse(state.pathParameters['id'] ?? '0') ?? 0;
                final nombre = state.extra as String? ?? 'Sector';
                return PantallaSectoresDetalles(
                  sectorId: id,
                  sectorNombre: nombre,
                );
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/PantallaSensores',
              builder: (context, state) => const PantallaSensores(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/configuracion',
              builder: (context, state) => const Pantalla_configuracion(),
            ),
          ],
        ),
      ],
    ),
  ],
);