# 📝 Método de Actualización - SectorService

## ✅ Implementado

Se agregó el método `updateSector()` al `SectorService.dart`:

```dart
Future<void> updateSector(int sectorId, SectorRequest sectorRequest) async {
  try {
    final token = await storage.read(key: "token");

    if (token == null) {
      throw Exception('Usuario no autenticado');
    }

    final response = await http.put(
      Uri.parse('$_baseUrl/sector/$sectorId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode(sectorRequest.toJson()),
    );

    if (response.statusCode != 204) {
      throw Exception('Error al actualizar sector: ${response.statusCode} - ${response.body}');
    }
  } catch (e) {
    print('Error al actualizar sector: $e');
    rethrow;
  }
}
```

---

## 🔌 Endpoint

```http
PUT /sector/{id}

Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
{
  "nombre": "Sector Actualizado",
  "ubicacion": "Nueva ubicación",
  "cultivo_id": 1,
  ...
}

Response: 204 No Content
```

---

## 💻 Cómo Usarlo

### **En una Pantalla de Edición**

```dart
// En pantalla_editar.dart o similar

class EditarSectorScreen extends StatefulWidget {
  final int sectorId;
  final String nombreActual;
  
  const EditarSectorScreen({
    required this.sectorId,
    required this.nombreActual,
  });

  @override
  State<EditarSectorScreen> createState() => _EditarSectorScreenState();
}

class _EditarSectorScreenState extends State<EditarSectorScreen> {
  late TextEditingController _nombreController;
  final SectorService _sectorService = SectorService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.nombreActual);
  }

  Future<void> _actualizarSector() async {
    if (_nombreController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El nombre no puede estar vacío')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final sectorRequest = SectorRequest(
        nombre: _nombreController.text,
        // ... otros campos
      );

      await _sectorService.updateSector(widget.sectorId, sectorRequest);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sector actualizado exitosamente'),
            backgroundColor: Color.fromRGBO(87, 138, 110, 1),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Sector'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del Sector',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _actualizarSector,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Actualizar Sector'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }
}
```

---

## 📋 Checklist de Implementación

- [x] Método `updateSector()` agregado
- [x] Validación de token
- [x] HTTP PUT request correcto
- [x] Validación de respuesta 204
- [x] Manejo de errores
- [x] Sin errores de compilación

---

## 🧪 Testing

```dart
// Test en consola o emulador

// 1. Obtener un sector existente
final sectores = await SectorService().fetchSectors();
final sector = sectores.first;

// 2. Crear request con nuevos datos
final request = SectorRequest(
  nombre: 'Nombre Actualizado',
  ubicacion: sector.ubicacion,
  // ... otros campos igual
);

// 3. Actualizar
try {
  await SectorService().updateSector(sector.id, request);
  print('✓ Actualización exitosa');
} catch (e) {
  print('✗ Error: $e');
}

// 4. Verificar cambios
final sectorActualizado = await SectorService().fetchSectorDetails(sector.id);
print('Nuevo nombre: ${sectorActualizado.nombre}');
```

---

## 📱 Ejemplo Visual

```
┌─────────────────────────┐
│ ◀ Editar Sector         │
├─────────────────────────┤
│                         │
│ Nombre                  │
│ ┌───────────────────┐   │
│ │ Sector Nuevo     │   │
│ └───────────────────┘   │
│                         │
│ Ubicación               │
│ ┌───────────────────┐   │
│ │ Nueva ubicación  │   │
│ └───────────────────┘   │
│                         │
│ [Actualizar Sector]     │
│                         │
└─────────────────────────┘
```

---

## ⚠️ Notas Importantes

1. **Respuesta 204**
   - El servidor retorna `204 No Content`
   - No tiene body en la respuesta
   - Indica actualización exitosa

2. **Token Requerido**
   - Obtiene token del secure storage
   - Lo incluye en header Authorization
   - Lanza excepción si no hay token

3. **SectorRequest**
   - Debe tener todos los campos requeridos
   - El método `toJson()` los serializa
   - Se envía completo (PUT) no parcial (PATCH)

4. **Manejo de Errores**
   - Try/catch para excepciones
   - Validación de statusCode 204
   - Print de logs para debugging
   - Rethrow para propagación

---

## 🔀 Diferencia con POST

```
POST (Crear):
├─ Endpoint: /sector
├─ Response: 201 Created + body (nuevo recurso)
└─ Usa: createSector()

PUT (Actualizar completo):
├─ Endpoint: /sector/{id}
├─ Response: 204 No Content (sin body)
└─ Usa: updateSector()

PATCH (Actualizar parcial):
├─ Endpoint: /sector/{id}
├─ Response: 200 OK + body (recurso actualizado)
└─ No implementado en este caso
```

---

**¡Método de actualización listo para usar!** ✅
