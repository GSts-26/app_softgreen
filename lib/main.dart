import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; // IMPORTANTE
import 'package:softgreen/Dise%C3%B1os/SplashScreen.dart';

import 'package:softgreen/Dise%C3%B1os/pantalla_editar.dart';
import 'package:softgreen/Dise%C3%B1os/pantalla_perfil.dart';

import 'Diseños/scanner.dart';
import 'Diseños/2pantalla_acceso.dart';
import 'Diseños/3pantalla_login.dart';
import 'Diseños/4pantalla_incio.dart';

import 'Diseños/pantalla_miembros.dart';
import 'Diseños/pantalla_notificaciones.dart';
import 'Diseños/pantalla_configuracion.dart';
import 'Diseños/pantalla_informes.dart';
import 'Diseños/pantalla_horario.dart';
import 'Diseños/pantalla_reportes.dart';

import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_CO', null); // Carga meses

  runApp(const SoftGreenApp());
}

class SoftGreenApp extends StatelessWidget {
  const SoftGreenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SoftGreen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Manrope'),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/access': (context) => const Pantalla_acceso(),
        '/login': (context) => const Pantalla_login(),
        '/sesion': (context) => const Pantalla_inicio(),
        '/miembros': (context) => const Pantalla_miembros(),
        '/perfil': (context) => const Pantalla_perfil(),
        '/editar': (context) => const Pantalla_editar(),
        '/scanner': (context) => const ScannerScreen(),
        '/notificaciones': (context) => const Pantalla_notificaciones(),
        '/configuracion': (context) => const Pantalla_configuracion(),
        '/informes': (context) => const Pantalla_informes(),
        '/horario': (context) => const Pantalla_horario(),
        '/reportes': (context) => const Pantalla_reportes(),
      },
    );
  }
}
