# 📋 Guía de Uso - Pantalla de Reportes

## 🚀 Inicio Rápido

### 1. **Los archivos están listos**
```
✅ lib/vistas/pantalla_reportes.dart
✅ lib/services/ReportService.dart  
✅ lib/models/response/reporte_dto.dart
```

### 2. **Cambios necesarios en tu código**

#### Paso 1: Actualizar `env.dart`
Asegúrate de tener:
```dart
class Env {
  static const apiUrl = 'https://tuapi.com';  // Tu URL
}
```

#### Paso 2: Actualizar `ReportService`
Si tienes autenticación diferente, ajusta:
```dart
// En el constructor o cuando sea necesario
final token = await AuthService().getToken();
final reportService = ReportService(token: token);
```

#### Paso 3: Usar en el Dashboard
En `dashboard.dart`, agregar la navegación:
```dart
// En el tile o botón de reportes
onTap: () {
  context.go('/reportes');
},
```

---

## 📱 Características por Pantalla

### **Pantalla 1: Modal de Opciones**
```
Al abrir: Pantalla_reportes()
├─ Mostrar modal automáticamente
├─ Opción 1: Generar informe
│  ├─ Navega a GenerarReporteScreen
│  └─ Cierra modal
├─ Opción 2: Últimos informes
│  ├─ Carga de API
│  ├─ Muestra lista
│  └─ Cierra modal
```

### **Pantalla 2: Generar Reporte**
```
GenerarReporteScreen()
├─ AppBar blanco con flecha atrás
├─ Título: "Crear reporte nuevo"
├─ Selector de Sector (dropdown)
├─ Selector de Fecha Inicio
├─ Selector de Fecha Fin
├─ Validación de campos
├─ Botón "Ejecutar Informe"
│  ├─ Loading state
│  └─ Llamada a API POST
└─ Línea gris divisoria
```

### **Pantalla 3: Lista de Reportes**
```
Pantalla_reportes (después de modal)
├─ Lista de ReporteDto
├─ Cada card contiene:
│  ├─ Icono de documento
│  ├─ Tipo de reporte
│  ├─ Fechas (inicio - fin)
│  ├─ Fecha generación
│  └─ Botón descarga
├─ Estado vacío (si no hay reportes)
└─ Botón flotante para generar
```

---

## 🔌 Integración API

### **Endpoint 1: POST /reports/generate-range**
```dart
// Entrada
{
  "userId": 1,
  "sectorId": 5,
  "start": "2024-01-01T00:00:00Z",
  "end": "2024-12-31T23:59:59Z"
}

// Salida
"Report generation initiated. You will be notified..."
```

**Cómo se llama:**
```dart
await _reportService.generarReportePorRango(
  userId: 1,
  sectorId: 5,
  start: DateTime(2024, 1, 1),
  end: DateTime(2024, 12, 31),
);
```

### **Endpoint 2: GET /reports/mios**
```dart
// Parámetros: Token en Authorization header

// Respuesta: Array<ReporteDto>
[
  {
    "tipoReporte": "Mensual",
    "fechaInicio": "2024-01-01T00:00:00Z",
    "fechaFin": "2024-01-31T23:59:59Z",
    "s3Url": "https://s3.bucket.com/report.pdf",
    "generadoEn": "2024-02-01T10:30:00Z"
  }
]
```

**Cómo se llama:**
```dart
final reportes = await _reportService.obtenerMisReportes();
```

---

## 🎨 Personalización

### **Cambiar Colores**
```dart
const Color verdeP = Color.fromRGBO(87, 138, 110, 1);   // Cambiar aquí
const Color negro = Color.fromRGBO(64, 64, 64, 1);
const Color gris = Color.fromRGBO(165, 165, 171, 1);
```

### **Cambiar Textos**
```dart
// En _ReportOptionsModal.build()
Text('Informes')  // Cambiar título del modal

// En GenerarReporteScreen.build()
'Crear reporte nuevo'  // Cambiar título
```

### **Cambiar Sectores**
```dart
// En GenerarReporteScreenState._initState()
final Map<int, String> _sectores = {
  1: 'Tu Sector 1',
  2: 'Tu Sector 2',
  3: 'Tu Sector 3',
};
```

---

## 🐛 Troubleshooting

### **Error: "Error al obtener reportes"**
```
Causa: API no responde
Solución: 
1. Verificar Env.apiUrl correcto
2. Verificar token válido
3. Verificar respuesta del backend
```

### **Error: "Completa todos los campos"**
```
Causa: Usuario no seleccionó todo
Solución:
✓ Sector debe estar seleccionado
✓ Fecha inicio debe estar seleccionada
✓ Fecha fin debe estar seleccionada
✓ Fecha fin > Fecha inicio
```

### **DatePicker no abre**
```
Causa: Contexto inválido
Solución:
1. Usar showDatePicker correctamente
2. Verificar builder del Theme
3. Usar mounted para evitar memory leaks
```

### **Descarga no funciona**
```
Causa: Falta dependencia o permisos
Solución:
1. Agregar: dio: ^5.3.0
2. Agregar: path_provider: ^2.1.0
3. Descomenta código en _downloadReport()
4. Agregar permisos en AndroidManifest.xml
```

---

## 📦 Dependencias Requeridas

Verifica en `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  google_fonts: ^4.0.0
  intl: ^0.19.0
  # Opcionales para descarga:
  dio: ^5.3.0
  path_provider: ^2.1.0
  open_file: ^3.2.1
```

Si falta alguna:
```bash
flutter pub add dio
flutter pub add path_provider
flutter pub add open_file
```

---

## 🧪 Testing Manual

### **Test 1: Verificar Modal**
```
1. Abrir pantalla de reportes
   ✓ Debe mostrar modal automáticamente
2. Ver dos opciones
   ✓ "Generar informe"
   ✓ "Últimos informes"
3. Cerrar modal (tap afuera)
   ✓ Debe cerrar sin problemas
```

### **Test 2: Generar Reporte**
```
1. Clic en "Generar informe"
   ✓ Navega a GenerarReporteScreen
2. Dejar campos vacíos
   ✓ Clic en botón: muestra error
3. Seleccionar sector
   ✓ Dropdown abre correctamente
4. Seleccionar fechas
   ✓ DatePickers funcionan
5. Ejecutar
   ✓ Loading spinner aparece
   ✓ Esperar respuesta
   ✓ Vuelve a pantalla anterior
```

### **Test 3: Listar Reportes**
```
1. Clic en "Últimos informes"
   ✓ Cierra modal
   ✓ Carga lista
2. Ver cards
   ✓ Icono visible
   ✓ Datos completos
   ✓ Botón descarga presente
3. Clic en descarga
   ✓ Inicia descarga
   ✓ Muestra progreso
   ✓ Notificación al terminar
```

---

## 📊 Ejemplo de Integración Completa

```dart
// En dashboard.dart o donde necesites

// 1. Navegar a reportes
GestureDetector(
  onTap: () => context.go('/reportes'),
  child: _FunctionTile(
    icon: Icons.assessment,
    label: 'Informes',
  ),
),

// 2. En pantalla_reportes.dart (ya está hecho)
class Pantalla_reportes extends StatefulWidget {
  // ...
}

// 3. El flujo es automático:
// - Abre pantalla → Muestra modal
// - Elige opción → Navega o carga
// - Genera o lista → API call
// - Resultado → SnackBar + actualización
```

---

## 🔐 Notas de Seguridad

```dart
// ✅ Hacer
- Incluir token en Authorization: Bearer
- Validar campos antes de enviar
- Manejar excepciones
- Mostrar mensajes útiles

// ❌ Evitar
- Exponer URLs de S3
- Almacenar archivos sin protección
- Ignorar errores de red
- Cargar reportes sin paginación (si hay muchos)
```

---

## 📞 Contacto & Soporte

Si tienes problemas:
1. Revisar archivo `REPORTES_IMPLEMENTACION.md`
2. Revisar archivo `REPORTES_GUIA.md`
3. Verificar logs en consola
4. Verificar respuesta de API

---

**¡Listo para usar!** 🚀

Todos los archivos están implementados y listos.
Solo necesitas:
1. ✅ Urls correctas
2. ✅ Token válido
3. ✅ API respondiendo
4. ✅ Compilar: `flutter pub get && flutter run`
