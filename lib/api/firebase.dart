import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:softgreen/models/request/FCMToken.dart';
import 'package:softgreen/services/NotificationManager.dart';
import 'package:softgreen/services/auth_service.dart';

class Firebaseinit {
  final _firebaseApp = FirebaseMessaging.instance;
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<void> initialize() async {
    await _firebaseApp.requestPermission();
    final token = await _firebaseApp.getToken();
     AuthService().token(FCMToken(token: token ?? ''));
    print("Firebase Messaging Token: $token");

    // Manejar notificaciones cuando la app está abierta
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('¡Mensaje recibido mientras la app estaba abierta!');
      print('Datos: ${message.data}');

      if (message.notification != null) {
        print('Notificación: ${message.notification!.title}');
        print('Cuerpo: ${message.notification!.body}');
        
        // Mostrar notificación de diseño mejorado
        mostrarCustomNotification(
          title: message.notification!.title ?? 'Nueva notificación',
          body: message.notification!.body ?? '',
        );

        // Notificar a los listeners para actualizar pantalla de notificaciones
        NotificationManager().notifyNewNotification();
      }
    });

    // Manejar cuando el usuario da click en una notificación (app en foreground o background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Notificación abierta: ${message.notification?.title}');
      // Navegar a la pantalla de notificaciones
      final context = navigatorKey.currentContext;
      if (context != null) {
        context.go('/notificaciones');
      }
    });

    // Manejar notificaciones cuando la app estaba completamente cerrada
    final initialMessage = await _firebaseApp.getInitialMessage();
    if (initialMessage != null) {
      print('App abierta desde notificación cerrada: ${initialMessage.notification?.title}');
      // Navegar a notificaciones después de que la app se carga
      Future.delayed(Duration(milliseconds: 500), () {
        final context = navigatorKey.currentContext;
        if (context != null) {
          context.go('/notificaciones');
        }
      });
    }
  }

  // Se renombra la función para reflejar que es una notificación más elaborada
  void mostrarCustomNotification({
    required String title,
    required String body,
  }) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    // --- Diseño Mejorado para SnackBar ---
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // Para que se parezca más a una notificación en la esquina superior
        behavior: SnackBarBehavior.floating,
        // Margin ajustado para posicionarlo en la esquina superior derecha
        margin: const EdgeInsets.only(top: 10, right: 16, left: 16),
        // Color de fondo para que parezca una "tarjeta" flotante
        backgroundColor: Colors.transparent, // Fondo transparente
        elevation: 0, // Sin sombra del SnackBar
        duration: const Duration(seconds: 4),

        // Usamos un Card o Container con decoración para el diseño
        content: GestureDetector(
          onTap: () {
            // Ocultar SnackBar y navegar al hacer tap
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            context.go('/notificaciones');
          },
          child: Container(
            // El fondo blanco es para el contenido del "toast"
            decoration: BoxDecoration(
              color: Colors.white, // Fondo blanco para la tarjeta
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 4), // Sombra suave
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icono con el color verde principal
                const Padding(
                  padding: EdgeInsets.only(top: 4.0, right: 8.0),
                  child: Icon(
                    Icons.notifications_active,
                    color: Color.fromRGBO(87, 138, 110, 1), // Color verde
                    size: 24,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color.fromRGBO(
                              50, 50, 50, 1), // Color oscuro para el título
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        body,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color.fromRGBO(100, 100, 100,
                              1), // Color gris suave para el cuerpo
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Opcional: Icono de cierre o indicación
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: Color.fromRGBO(87, 138, 110, 0.7),
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}