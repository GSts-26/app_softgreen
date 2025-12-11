# 📱 Configuración de Notificaciones Push en SoftGreen

## ✅ Cambios Realizados

Se ha implementado un sistema completo de notificaciones push con los siguientes componentes:

### 1. **NotificationManager.dart** (Nuevo)
- Gestor singleton para manejar actualizaciones en tiempo real
- Sistema de listeners para notificar cambios a la pantalla de notificaciones
- Permite que la pantalla se refresque automáticamente cuando llega una notificación

### 2. **firebase.dart** (Actualizado)
- `Firebaseinit` clase mejorada con manejo completo de notificaciones
- **Toast flotante** al recibir notificaciones (app abierta)
- **Redirección automática** a pantalla de notificaciones al hacer click
- **Manejo de notificaciones cuando la app está cerrada**
- NavigatorKey global para manejo de rutas desde Firebase

### 3. **pantalla_notificaciones.dart** (Actualizado)
- Integración con NotificationManager
- Auto-actualización de notificaciones cuando llega una nueva
- Listeners que se activan al recibir mensajes push

### 4. **main.dart** (Actualizado)
- Inicialización de `Firebaseinit().initialize()` en `main()`
- NavigatorKey agregado al MaterialApp.router

---

## 🚀 Características Implementadas

### Toast Flotante
```
├─ Posición: Arriba a la derecha
├─ Duración: 5 segundos
├─ Diseño: Fondo verde primario, texto blanco
└─ Click: Redirige a pantalla de notificaciones
```

### Redirección
```
├─ App Abierta: Click en toast → Pantalla de notificaciones
├─ App en Background: Click en notificación → Pantalla de notificaciones
└─ App Cerrada: Click en notificación → Pantalla de notificaciones
```

### Auto-Actualización
```
└─ Pantalla de notificaciones se refresca automáticamente
   cuando llega una nueva notificación push
```

---

## 🔧 Configuración Requerida

### Android (AndroidManifest.xml)
El proyecto ya está configurado, pero verifica que incluya:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

### iOS (Info.plist)
Para iOS, verifica:

```xml
<key>UIBackgroundModes</key>
<array>
    <string>remote-notification</string>
</array>
```

---

## 📦 Dependencias Utilizadas

Las siguientes dependencias ya están en `pubspec.yaml`:

```yaml
firebase_core: ^4.2.1
firebase_messaging: ^16.0.4
go_router: ^17.0.0
```

No hay dependencias adicionales que instalar ✅

---

## 🧪 Pruebas

Para probar las notificaciones:

### 1. **Notificaciones en App**
   - Mantén la app abierta
   - Envía un mensaje desde Firebase Cloud Messaging
   - Deberías ver el toast flotante arriba a la derecha
   - Click en el toast → Va a notificaciones

### 2. **Notificaciones en Background**
   - Minimiza la app (no ciernes)
   - Envía un mensaje desde Firebase
   - Click en la notificación del sistema → Va a notificaciones

### 3. **Notificaciones con App Cerrada**
   - Cierra completamente la app
   - Envía un mensaje desde Firebase
   - Click en la notificación → Abre la app en pantalla de notificaciones

---

## 📊 Flujo de Datos

```
Firebase Cloud Messaging
        ↓
   Firebaseinit.initialize()
        ↓
   ┌────────────────────────────────────┐
   │  FirebaseMessaging.onMessage       │ ← App abierta
   │  (Mostrar toast flotante)          │
   └────────────────────────────────────┘
        ↓
   NotificationManager.notifyNewNotification()
        ↓
   pantalla_notificaciones._onNewNotification()
        ↓
   cargarNotificaciones() (Auto-refresco)
        
   ┌────────────────────────────────────┐
   │ FirebaseMessaging.onMessageOpenedApp│ ← Background
   │ (Navegar a notificaciones)          │
   └────────────────────────────────────┘

   ┌────────────────────────────────────┐
   │ _firebaseApp.getInitialMessage()   │ ← App cerrada
   │ (Navegar a notificaciones)          │
   └────────────────────────────────────┘
```

---

## 🎨 Diseño del Toast

- **Color**: Verde primario `Color.fromRGBO(87, 138, 110, 1)`
- **Shape**: BorderRadius de 12px
- **Elevation**: 4
- **Margin**: Top 20px, Right/Left 16px
- **Comportamiento**: Flotante sobre el contenido

---

## 🔐 Consideraciones de Seguridad

✅ Notificaciones autenticadas con Bearer token
✅ Validación en backend requerida
✅ Manejo seguro de mensajes
✅ Storage seguro con flutter_secure_storage

---

## 📝 Notas Importantes

1. **Asegúrate que Firebase Cloud Messaging esté habilitado** en la consola de Firebase
2. **El token FCM se envía automáticamente** al backend en `AuthService().token()`
3. **La ruta `/notificaciones` debe estar disponible** en app_router.dart (✅ Ya está)
4. **El navigatorKey debe estar en MaterialApp.router** (✅ Ya está)

---

## 🐛 Troubleshooting

### Las notificaciones no aparecen en app
- Verifica que `Firebaseinit().initialize()` se llama en `main()`
- Comprueba los permisos en AndroidManifest.xml
- Verifica en Logcat: `Firebase Messaging Token:`

### No redirige a notificaciones
- Asegúrate que NavigatorKey está en MaterialApp.router
- Verifica que la ruta `/notificaciones` existe en app_router.dart
- Comprueba que goRouter está correctamente configurado

### Auto-refresco no funciona
- Verifica que `_notificationManager.addListener()` se llama en `initState`
- Comprueba que `_notificationManager.removeListener()` se llama en `dispose`
- Verifica que `NotificationManager()` es un singleton

---

**¡Sistema de notificaciones completamente implementado! 🎉**
