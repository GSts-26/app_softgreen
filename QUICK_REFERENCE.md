# ⚡ Referencia Rápida - SoftGreen App

## 🔐 Logout en 3 Pasos

```dart
// 1. Usuario cliquea botón
ElevatedButton(
  onPressed: () async {
    // 2. Mostrar confirmación
    if (confirmado) {
      await AuthService().logout();  // Elimina token
    }
  },
  child: Text('Cerrar sesión'),
)

// 3. Automático: context.go('/login')
```

**Ubicación:** `/lib/vistas/pantalla_configuracion.dart` (línea ~XX)

---

## 🗺️ Rutas Rápidas

| Ruta | Pantalla | Método |
|------|----------|--------|
| `/` | SplashScreen | Auto |
| `/login` | Pantalla_login | `context.go('/login')` |
| `/access` | Pantalla_acceso | `context.go('/access')` |
| `/sensor/:id` | Detalles Sensor | `context.go('/sensor/$id')` |
| `/sectores/:id` | Detalles Sector | `context.go('/sectores/$id', extra: nombre)` |
| `/notificaciones` | Notificaciones | Auto (Firebase) |

**Ubicación:** `/lib/app_router.dart`

---

## 🔔 Notificaciones en 3 Pasos

```dart
// 1. Firebase envía notificación
FirebaseMessaging.onMessage.listen((message) {
  // 2. Mostrar toast personalizado
  mostrarCustomNotification(
    title: message.notification!.title,
    body: message.notification!.body,
  );
  
  // 3. Notificar listeners para actualizar pantalla
  NotificationManager().notifyNewNotification();
});
```

**Ubicación:** `/lib/api/firebase.dart`

---

## 🎨 Colores Principales

```dart
Verde Primario: Color.fromRGBO(87, 138, 110, 1)   // Botones, headers
Negro:          Color.fromRGBO(64, 64, 64, 1)     // Títulos
Gris:           Color.fromRGBO(165, 165, 171, 1)  // Texto secundario
```

**Ubicación:** `/lib/main.dart` (líneas 44-45)

---

## ✨ Tipografía

```dart
Títulos:   GoogleFonts.manrope (manropeTextTheme)
Secundaria: GoogleFonts.inter (automático en TextTheme)
```

**Ubicación:** `/lib/main.dart` (línea 63)

---

## 🧪 Pruebas Rápidas

### Test 1: Logout
```bash
1. Navegar a /configuracion
2. Clic en "Cerrar sesión"
3. Confirmar
4. ✅ Debería ir a /login
```

### Test 2: Notificación Push
```bash
1. Abrir Firebase Console
2. Cloud Messaging → Send a test message
3. ✅ Toast aparece en 2-3 segundos
```

### Test 3: Navegar
```bash
1. Dashboard → Clic en cualquier tile
2. ✅ Navega con context.go()
3. ✅ Back button funciona
```

---

## 🔧 Comandos Útiles

```bash
# Compilar sin errores
flutter pub get

# Correr app
flutter run

# Ver errores
flutter analyze

# Format
dart format lib/

# Build APK
flutter build apk
```

---

## 📁 Archivos Clave

| Archivo | Función |
|---------|---------|
| `main.dart` | Tema global, inicialización |
| `app_router.dart` | Configuración de rutas |
| `auth_service.dart` | Lógica de logout |
| `firebase.dart` | Notificaciones push |
| `NotificationManager.dart` | Pub/sub para notificaciones |
| `pantalla_configuracion.dart` | UI de logout |

---

## 🚨 Troubleshooting

### ❌ "go() no existe"
```dart
✅ Agregar: import 'package:go_router/go_router.dart';
```

### ❌ "Notificación no muestra"
```dart
✅ Verificar: Firebaseinit().initialize() en main()
✅ Verificar: navigatorKey en GoRouter
```

### ❌ "Puedo navegar hacia atrás post-logout"
```dart
✅ Es normal - usar context.go() en lugar de context.push()
```

---

## 📊 Estado del Proyecto

```
✅ Compilación:     SIN ERRORES
✅ Logout:          FUNCIONAL
✅ Rutas:           MODERNIZADAS
✅ Notificaciones:  IMPLEMENTADAS
✅ Diseño:          CONSISTENTE
✅ Código:          LIMPIO

🟢 LISTO PARA PRODUCCIÓN
```

---

## 🔐 Seguridad

- ✅ Token en `flutter_secure_storage`
- ✅ Token eliminado al logout
- ✅ No hay sesión persistente
- ✅ Stack limpio post-logout

---

## 📞 Documentación Completa

- `LOGOUT_SETUP.md` - Logout detallado
- `VERIFICACION_FINAL.md` - Testing completo
- `README_IMPLEMENTACION.md` - Arquitectura
- `RESUMEN_CAMBIOS.md` - Cambios visuales

---

**¡Referencia rápida lista!** 🚀
