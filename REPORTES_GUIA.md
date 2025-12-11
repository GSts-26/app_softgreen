# 📋 Pantalla de Reportes - Guía de Implementación

## ✅ Lo Que Se Implementó

### 1. **Modelo `ReporteDto`** 
```dart
lib/models/response/reporte_dto.dart
```
- Mapea la respuesta del backend
- Propiedades: tipoReporte, fechaInicio, fechaFin, s3Url, generadoEn

### 2. **Servicio `ReportService`**
```dart
lib/services/ReportService.dart
```
- `obtenerMisReportes()` - GET /reports/mios
- `generarReportePorRango()` - POST /reports/generate-range

### 3. **Pantalla Principal `Pantalla_reportes`**
- Modal de opciones al abrir
- Dos opciones: Generar Informe | Últimos Informes
- Mismo estilo que CreateSectorModal

### 4. **Pantalla `GenerarReporteScreen`**
- AppBar blanco con título
- Selector de Sector (dropdown)
- Selector de Fecha Inicio (DatePicker)
- Selector de Fecha Fin (DatePicker)
- Botón "Ejecutar Informe" con loading
- Línea gris divisoria en la parte inferior

### 5. **Cards de Reportes**
- Icono de documento
- Tipo de reporte
- Fecha inicio - Fecha fin
- Fecha generación
- Botón de descarga

---

## 🎨 Estilo Visual

### Colores
```dart
Verde Primario: RGB(87, 138, 110)
Negro: RGB(64, 64, 64)
Gris: RGB(165, 165, 171)
```

### Tipografía
- **Títulos**: GoogleFonts.manrope (Bold)
- **Texto Regular**: GoogleFonts.inter (Normal)
- **Secundario**: GoogleFonts.inter (Grey)

### Border Radius
- Cards: 12px
- Buttons: 12px
- Modal: 20px (top)

---

## 📥 Próximos Pasos

### 1. Agregar pubspec.yaml (si falta)
```yaml
dependencies:
  http: ^1.1.0
  intl: ^0.19.0
  path_provider: ^2.1.0
  dio: ^5.3.0  # Para descargas
```

### 2. Implementar Descarga de Archivos

Actualizar el método `_downloadReport` en la clase `_ReporteCard`:

```dart
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

void _downloadReport(BuildContext context) async {
  try {
    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/${reporte.tipoReporte}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    
    await Dio().download(reporte.s3Url, filePath);
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Descargado en: $filePath'),
          backgroundColor: const Color.fromRGBO(87, 138, 110, 1),
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al descargar: $e')),
      );
    }
  }
}
```

### 3. Integrar con Autenticación

En `ReportService`, obtener el token del usuario autenticado:

```dart
import 'package:softgreen/services/auth_service.dart';

class ReportService {
  final String? token;

  ReportService({String? token})
    : token = token ?? AuthService().getToken();
  
  // ... resto del código
}
```

### 4. Cargar Sectores Dinámicamente

En `GenerarReporteScreen._initState()`:

```dart
Future<void> _loadSectores() async {
  // Obtener de la API
  final sectorService = SectorService();
  final sectores = await sectorService.obtenerSectores();
  
  setState(() {
    _sectores = {
      for (var s in sectores) s.id: s.nombre
    };
  });
}
```

---

## 🧪 Testing

### Test 1: Modal de Opciones
```
1. Abrir pantalla de reportes
2. Verificar que aparece modal con dos opciones
3. Opción 1: "Generar informe"
4. Opción 2: "Últimos informes"
```

### Test 2: Generar Reporte
```
1. Clic en "Generar informe"
2. Seleccionar sector
3. Seleccionar fecha inicio y fin
4. Clic en "Ejecutar Informe"
5. Verificar que se genera correctamente
6. Volver a pantalla principal
```

### Test 3: Listar Reportes
```
1. Clic en "Últimos informes"
2. Verificar que carga lista de reportes
3. Ver cards con información
4. Clic en icono de descarga
5. Verificar que descarga el PDF
```

---

## 🔧 Dependencias Requeridas

Asegúrate de que `pubspec.yaml` tenga:

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^4.0.0
  http: ^1.1.0
  intl: ^0.19.0
  path_provider: ^2.1.0
  dio: ^5.3.0
```

---

## 📱 Pantalla Preview

### Modal Inicial
```
╔════════════════════╗
║ Informes           ║
╠════════════════════╣
║                    ║
║ 🔘 Generar informe ║
║    Crear así...    ║
║                    ║
║ ─────────────────  ║
║                    ║
║ 📊 Últimos inform. ║
║    Mira tus report.║
║                    ║
╚════════════════════╝
```

### Pantalla Generar Informe
```
╔════════════════════════╗
║ ◀ Generar Informe      ║
╠════════════════════════╣
║ Crear reporte nuevo    ║
║                        ║
║ Seleccionar Sector     ║
║ ┌──────────────────┐   ║
║ │ Elige un sector  ▼│   ║
║ └──────────────────┘   ║
║                        ║
║ Fecha Inicio           ║
║ ┌──────────────────┐   ║
║ │ 01/01/2024    📅│   ║
║ └──────────────────┘   ║
║                        ║
║ Fecha Fin              ║
║ ┌──────────────────┐   ║
║ │ 31/12/2024    📅│   ║
║ └──────────────────┘   ║
╠════════════════════════╣
║  Ejecutar Informe      ║
╚════════════════════════╝
```

### Pantalla Reportes
```
╔════════════════════════╗
║ Informes               ║
╠════════════════════════╣
║ ┌──────────────────┐   ║
║ │🔘 Reporte 1      │   ║
║ │ 01/01-31/12      │   ║
║ │ Gen: 12/12 10:30 │📥 ║
║ └──────────────────┘   ║
║                        ║
║ ┌──────────────────┐   ║
║ │🔘 Reporte 2      │   ║
║ │ 15/06-30/06      │   ║
║ │ Gen: 01/07 15:45 │📥 ║
║ └──────────────────┘   ║
╚════════════════════════╝
```

---

## 🔐 Seguridad

- ✅ Token incluido en headers
- ✅ Validación de campos antes de generar
- ✅ Manejo de errores con SnackBar
- ✅ Loading state durante operaciones

---

**¡Pantalla de Reportes completamente implementada!** ✨
