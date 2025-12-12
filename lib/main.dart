import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:softgreen/providers/user_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart'; // IMPORTANTE
import 'package:softgreen/api/firebase.dart';
import 'package:softgreen/app_router.dart';

import 'package:forui/forui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      // 1. apiKey
      apiKey: 'AIzaSyDluqhUgnHDSK_kkYu1pr38v9DlF411AUU',

      // 2. appId
      appId: '1:544366105455:android:fc3623e20e142803694e9a',

      // 3. messagingSenderId
      messagingSenderId: '544366105455',

      // 4. projectId
      projectId: 'kalip-7c1c045',

      // 5. storageBucket
      storageBucket: 'kalip-7c1c045.firebasestorage.app',
    ),
  );

  // Inicializar Firebase Messaging
  await Firebaseinit().initialize();

  await initializeDateFormatting('es_CO', null); // Carga meses

  runApp(const SoftGreenApp());
}

class SoftGreenApp extends StatelessWidget {
  const SoftGreenApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color verdeP = Color.fromRGBO(87, 138, 110, 1);
    const Color negro = Color.fromRGBO(64, 64, 64, 1);
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: FAnimatedTheme(
        data: FThemes.zinc.light, // Tema de Forui
        child: MaterialApp.router(
          title: 'SoftGreen',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColor: verdeP,

            colorScheme: ColorScheme.light(
              primary: verdeP, // El color principal
              secondary: negro, // Color secundario/de acento
              surface: Colors.white,
              onSurface: negro, // Color del texto/iconos en superficies
              // Puedes extender esto con más colores
            ),
            textTheme: GoogleFonts.manropeTextTheme(
              Theme.of(context).textTheme,
            ),
          ),

          routerConfig: appRouter,
        ),
      ),
    );
  }
}
