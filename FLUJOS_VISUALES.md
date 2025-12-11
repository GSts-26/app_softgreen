# 🎬 Flujos de Funcionamiento - SoftGreen App

## 1️⃣ Flujo de Logout

```
┌─────────────────────────────────────────────────────────────┐
│  USUARIO EN PANTALLA DE CONFIGURACIÓN                      │
│  (Pantalla_configuracion.dart)                             │
└─────────────────────────────────────────────────────────────┘
                            │
                            │ Clic en botón
                            │ "Cerrar sesión"
                            ▼
┌─────────────────────────────────────────────────────────────┐
│  DIÁLOGO DE CONFIRMACIÓN                                   │
│                                                             │
│  ┌────────────────────────────────────────────┐           │
│  │ ¿Cerrar sesión?                            │           │
│  │                                            │           │
│  │ Se eliminará tu token de acceso y tendrás │           │
│  │ que volver a iniciar sesión.              │           │
│  │                                            │           │
│  │ [Cancelar]   [Cerrar sesión ✓]            │           │
│  └────────────────────────────────────────────┘           │
└─────────────────────────────────────────────────────────────┘
                    │
      ┌─────────────┴─────────────┐
      │                           │
      │ Cancelar                  │ Confirmar
      │                           │
      ▼                           ▼
   (Nada)              await AuthService().logout()
                              │
                              ▼
                    ┌──────────────────────┐
                    │ Elimina token del    │
                    │ flutter_secure_storage
                    └──────────────────────┘
                              │
                              ▼
                      context.go('/login')
                              │
                              ▼
        ┌──────────────────────────────────────────┐
        │  PANTALLA DE LOGIN                       │
        │  (Pantalla_login.dart)                   │
        │                                          │
        │  El usuario debe volver a iniciar sesión│
        │  NO hay back button para volver atrás    │
        └──────────────────────────────────────────┘
```

---

## 2️⃣ Flujo de Notificaciones Push

### A) App Abierta (Foreground)

```
┌────────────────────────────────┐
│  FIREBASE CLOUD MESSAGING      │
│  (Servidor enviando)           │
└────────────────────────────────┘
        │
        │ Notificación llega
        │
        ▼
┌────────────────────────────────┐
│  onMessage listener            │
│  (app está en foreground)      │
└────────────────────────────────┘
        │
        ├─ 1. mostrarCustomNotification()
        │     ↓
        │     ┌──────────────────────────────────┐
        │     │  TOAST PERSONALIZADO             │
        │     │  ┌────────────────────────────┐ │
        │     │  │ 🔔 Título de notificación │ │
        │     │  │    Descripción...          │ │ → ▶
        │     │  │ (tap to dismiss)           │ │
        │     │  └────────────────────────────┘ │
        │     │                                  │
        │     │ Posición: Esquina sup-derecha  │
        │     │ Duración: 4-5 segundos         │
        │     └──────────────────────────────────┘
        │
        └─ 2. NotificationManager().notifyNewNotification()
              ↓
              Notifica a todos los listeners
              ↓
              pantalla_notificaciones.dart se refresca
```

### B) App en Background + Clic

```
┌────────────────────────────────┐
│  FIREBASE CLOUD MESSAGING      │
│  (Usuario da clic en notif.)   │
└────────────────────────────────┘
        │
        │ Clic en notificación
        │
        ▼
┌────────────────────────────────┐
│  onMessageOpenedApp listener   │
└────────────────────────────────┘
        │
        │ context.go('/notificaciones')
        │
        ▼
┌──────────────────────────────────┐
│  PANTALLA DE NOTIFICACIONES      │
│  (pantalla_notificaciones.dart)  │
│                                  │
│  Lista de notificaciones cargada │
│  Auto-refresh configurado        │
└──────────────────────────────────┘
```

### C) App Cerrada (Cold Start)

```
┌────────────────────────────────────┐
│  USER TAPS NOTIFICATION IN PANEL   │
└────────────────────────────────────┘
        │
        │ getInitialMessage()
        │
        ▼
┌────────────────────────────────────┐
│  APP INICIA (SplashScreen)         │
│  - Firebase se inicializa          │
│  - Delay de 500ms                  │
└────────────────────────────────────┘
        │
        │ context.go('/notificaciones')
        │
        ▼
┌──────────────────────────────────┐
│  PANTALLA DE NOTIFICACIONES      │
└──────────────────────────────────┘
```

---

## 3️⃣ Flujo de Navegación (GoRouter)

```
                   ┌──────────────┐
                   │ SPLASH (/)   │
                   └──────┬───────┘
                          │
                ┌─────────┴──────────┐
                │                    │
                ▼                    ▼
        ┌──────────────┐      ┌──────────────┐
        │ LOGIN (/login)│      │ HOME (/home) │
        │              │      │              │
        │ "Iniciar"    │      │ + 5 menús    │
        └──────┬───────┘      └──────────────┘
               │                     │
        context.go('/access')        │
               │                     │
               ▼                     │
        ┌──────────────┐             │
        │ ACCESS       │             │
        │ (/access)    │             │
        │              │             │
        │ "Continuar"  │             │
        └──────┬───────┘             │
               │                     │
        context.go('/home')          │
               │                     │
               └─────────┬───────────┘
                         │
                  ┌──────┴──────────────────────────────┐
                  │                                     │
                  │  BOTTOM NAVIGATION (5 tabs)        │
                  │                                     │
        ┌─────────▼──────────────────────────┐        │
        │ TAB 1: HOME (/)                    │        │
        │ TAB 2: REPORTES (/reportes)        │        │
        │ TAB 3: HORARIO (/horario)          │        │
        │ TAB 4: SENSORES (/sensores)        │        │
        │ TAB 5: CONFIGURACION (/config)     │        │
        └────────┬───────────────────────────┘        │
                 │                                     │
        ┌────────┴────────────────────────┬──────────┬┴──────────┬──────────┐
        │                                 │          │           │          │
        ▼                                 ▼          ▼           ▼          ▼
    ┌────────┐  ┌──────────────┐  ┌────────────┐  ┌──────────┐  ┌────────┐
    │INFORMES│  │SENSOR /:id   │  │MIEMBROS    │  │SCANNER   │  │LOGOUT  │
    │/informes  │/sensor/:id   │  │/miembros   │  │/scanner  │  │(Dialog)│
    └────────┘  └──────────────┘  └────────────┘  └──────────┘  └───┬────┘
                         │                                             │
                         ▼                                    AuthService.logout()
                   DETALLES SENSOR                            context.go('/login')
                   (Con ID del sensor)                              │
                                                                    ▼
                                                            ┌──────────────┐
    ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │ LOGIN (/login)│
    │SECTORES      │  │SECTOR/:id    │  │NOTIFICACIONES│ └──────────────┘
    │/sectores     │  │/sectores/:id │  │/notificaciones
    └──────────────┘  └──────────────┘  └──────────────┘
                             │
                             ▼
                      DETALLES SECTOR
                      (Con ID y nombre)
```

---

## 4️⃣ Flujo de Auto-Refresh de Notificaciones

```
┌─────────────────────────────────────────────────┐
│  PANTALLA DE NOTIFICACIONES ABIERTA            │
│  (pantalla_notificaciones.dart)                │
└─────────────────────────────────────────────────┘
        │
        │ initState()
        │
        ├─ cargarNotificaciones()
        │     ↓
        │     ┌─────────────────────────────┐
        │     │ Cargar desde API            │
        │     │ Mostrar lista inicial       │
        │     └─────────────────────────────┘
        │
        └─ _notificationManager.addListener(_onNewNotification)
             ↓
             Espera a notificaciones nuevas


┌─────────────────────────────────────────────────┐
│  LLEGA NOTIFICACIÓN NUEVA                      │
│  (firebase.dart - onMessage listener)          │
└─────────────────────────────────────────────────┘
        │
        ├─ mostrarCustomNotification()  (Toast)
        │
        └─ NotificationManager().notifyNewNotification()
             ↓
             Llama a todos los listeners registrados
             ↓
             _onNewNotification() en pantalla_notificaciones
             ↓
             cargarNotificaciones()  (vuelve a cargar)
             ↓
    ┌───────────────────────────────────┐
    │ LISTA SE ACTUALIZA AUTOMÁTICAMENTE │
    │ (La notificación nueva aparece)    │
    └───────────────────────────────────┘
```

---

## 5️⃣ Flujo de Sistema Completo

```
                    ┌──────────────────────┐
                    │ APP INICIA           │
                    │ (main.dart)          │
                    └──────────┬───────────┘
                               │
                ┌──────────────┴──────────────┐
                │                             │
                ▼                             ▼
        ┌───────────────────┐        ┌──────────────────┐
        │ Firebase Init     │        │ ThemeData        │
        │ (.initialize())   │        │ (Verde primario) │
        └──────────┬────────┘        └──────────────────┘
                   │
    ┌──────────────┴──────────────┐
    │                             │
    ▼                             ▼
┌─────────────┐          ┌──────────────────┐
│ Listeners   │          │ GoRouter Init    │
│ setup:      │          │ (16 rutas)       │
│ onMessage   │          │ (navigatorKey)   │
│ onOpened    │          └──────────────────┘
│ onInitial   │
└─────────────┘
    │
    └──────────┬────────────────┬──────────┬──────────┐
               │                │          │          │
               ▼                ▼          ▼          ▼
        ┌────────────┐  ┌─────────────┐  ┌──────┐  ┌──────────┐
        │ SplashScreen│ │ LoginScreen  │  │Home  │  │ Notif    │
        │ (/  )       │ │ (/login)     │  │(/home) │ │Manager   │
        └────────────┘ └─────────────┘  └──────┘  └──────────┘
            │                │
            └────┬───────────┘
                 │
            Usuario inicia sesión
                 │
                 ▼
        ┌──────────────────┐
        │ Token guardado   │
        │ (secure_storage) │
        └──────────────────┘
                 │
                 ▼
        ┌──────────────────┐
        │ HOME SCREEN      │
        │ (5 tabs activos) │
        └──────────────────┘
                 │
    ┌────────────┼────────────┐
    │            │            │
    ▼            ▼            ▼
┌─────────────┐ ┌──────────────────┐ ┌──────────────┐
│ Navegación  │ │ Notificaciones   │ │ Logout       │
│ entre       │ │ Push funcionando │ │ disponible   │
│ pantallas   │ │ con toast y      │ │              │
│ con GoRouter│ │ auto-refresh     │ │              │
└─────────────┘ └──────────────────┘ └──────────────┘
```

---

## 6️⃣ Flujo de Token en Autenticación

```
┌──────────────────────────────────────────────────┐
│  APP ABIERTA (PRIMERA VEZ)                      │
└──────────────────────────────────────────────────┘
        │
        ▼
    ┌─────────────────────────────┐
    │ SplashScreen check token    │
    │ (getToken from storage)     │
    └──────────┬──────────────────┘
               │
        ┌──────┴──────┐
        │             │
        │ No existe   │ Existe
        │             │
        ▼             ▼
    ┌────────────┐  ┌──────┐
    │ LoginScreen│  │Home  │
    └────────────┘  └──────┘
        │
        │ Usuario inicia sesión
        │
        ▼
    ┌──────────────┐
    │ API response │
    │ recibe token │
    └────────┬─────┘
             │
             ▼
    ┌──────────────────────────┐
    │ AuthService.saveToken()  │
    │ storage.write(           │
    │   key: 'token',          │
    │   value: newToken        │
    │ )                        │
    └────────┬─────────────────┘
             │
             ▼
    ┌──────────────┐
    │ HomeScreen   │
    │ (autenticado)│
    └──────────────┘


┌──────────────────────────────────────────────────┐
│  USUARIO HACE LOGOUT                            │
└──────────────────────────────────────────────────┘
        │
        │ Click "Cerrar sesión"
        │
        ▼
    ┌──────────────────┐
    │ Confirmación     │
    └────────┬─────────┘
             │ Confirma
             │
             ▼
    ┌──────────────────────────────┐
    │ AuthService.logout()         │
    │ storage.delete(key: 'token') │
    └────────┬─────────────────────┘
             │
             ▼
    ┌──────────────────────────┐
    │ context.go('/login')     │
    │ (Navega a login screen)  │
    └──────────┬───────────────┘
               │
               ▼
    ┌──────────────────────┐
    │ LoginScreen          │
    │ (debe volver a login)│
    └──────────────────────┘


┌──────────────────────────────────────────────────┐
│  APP CERRADA Y REABIERTA POST-LOGOUT           │
└──────────────────────────────────────────────────┘
        │
        ▼
    ┌──────────────────────────┐
    │ SplashScreen check token │
    │ (getToken from storage)  │
    └────────┬─────────────────┘
             │
             │ Token = null (fue eliminado)
             │
             ▼
    ┌─────────────────────┐
    │ LoginScreen         │
    │ (debe iniciar sesión│
    │ nuevamente)         │
    └─────────────────────┘
```

---

## 🎯 Resumen Visual

```
LOGIN
  ↓
HOME (5 tabs)
  ├─ Reportes
  ├─ Horario
  ├─ Sensores → /sensor/:id
  ├─ Configuración
  │   └─ Logout Dialog → AuthService.logout() → /login
  └─ Notificaciones ← Firebase push → Toast + Auto-refresh


FIREBASE MESSAGING
  ├─ onMessage (app abierta) → Toast + Refresh
  ├─ onMessageOpenedApp (click) → context.go('/notificaciones')
  └─ getInitialMessage (app cerrada) → context.go('/notificaciones')


TOKEN LIFECYCLE
  ├─ Login: storage.write(token)
  ├─ Home: storage.read(token)
  └─ Logout: storage.delete(token)
```

---

**¡Flujos completamente implementados y documentados!** ✨
