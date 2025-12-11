import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart'; // Asumo que Env está definido
import 'package:softgreen/models/response/reporte_dto.dart'; // Asegúrate de que este path sea correcto

class ReportService {
  final String _baseUrl = Env.apiUrl;
  final storage = const FlutterSecureStorage();

  // Obtener reportes del usuario autenticado
  Future<List<ReporteDto>> obtenerMisReportes() async {
    try {
      final token = await storage.read(key: "token");

      if (token == null) {
        throw Exception('Usuario no autenticado. Token no encontrado.');
      }

      final response = await http.get(
        Uri.parse('$_baseUrl/reports/mios'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((e) => ReporteDto.fromJson(e)).toList();
      } else {
        // Manejo de errores específicos del backend si es posible
        final errorBody = json.decode(response.body);
        throw Exception('Error al obtener reportes: ${response.statusCode} - ${errorBody['message'] ?? response.reasonPhrase}');
      }
    } catch (e) {
      print('Error en obtenerMisReportes: $e');
      rethrow;
    }
  }

  // Generar reporte por rango de fechas
  Future<String> generarReportePorRango({
    required int userId,
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final token = await storage.read(key: "token");

      if (token == null) {
        throw Exception('Usuario no autenticado. Token no encontrado.');
      }

      // El cuerpo debe ser un mapa y se codifica a JSON.
      // Además, se requiere un ajuste en la codificación del cuerpo
      // para asegurar que se envíe como JSON en el POST.
      final requestBody = json.encode({
        'start': start.toIso8601String(),
        'end': end.toIso8601String(),
      });
      // 1. Formatear las fechas a String en formato ISO 8601
    final startDateString = start.toIso8601String();
    final endDateString = end.toIso8601String();

    // 2. Construir la URL con Query Parameters
    final uri = Uri.parse('$_baseUrl/reports/generate-range').replace(
      queryParameters: {
        // Los RequestParam esperan las claves en la URL
        'start': startDateString,
        'end': endDateString,
      },
    );
      
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: requestBody,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Asumo que el cuerpo de la respuesta es el reporte o un mensaje
        // de éxito, devolviendo directamente el cuerpo de la respuesta.
        return response.body;
      } else {
        final errorBody = json.decode(response.body);
        throw Exception('Error al generar reporte: ${response.statusCode} - ${errorBody['message'] ?? response.reasonPhrase}');
      }
    } catch (e) {
      print('Error en generarReportePorRango: $e');
      rethrow;
    }
  }
}