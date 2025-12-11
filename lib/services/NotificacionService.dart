import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart';
import 'package:softgreen/models/response/NotificacionResponse.dart';

class NotificacionService {
  final String _baseUrl = Env.apiUrl;
  final storage = const FlutterSecureStorage();

  /// Obtener todas las notificaciones del usuario autenticado
  Future<List<NotificacionResponse>> fetchNotificaciones() async {
    try {
      final token = await storage.read(key: "token");
      if (token == null) throw Exception("Usuario no autenticado");

      final response = await http.get(
        Uri.parse('$_baseUrl/notificaciones'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> body = json.decode(response.body);
        return body.map((e) => NotificacionResponse.fromJson(e)).toList();
      } else {
        print("Error ${response.statusCode}: ${response.body}");
        throw Exception("Error al obtener las notificaciones");
      }
    } catch (e) {
      print("Error en fetchNotificaciones: $e");
      rethrow;
    }
  }

  /// Obtener cantidad de no leídas
  Future<int> fetchUnreadCount() async {
    try {
      final token = await storage.read(key: "token");
      if (token == null) throw Exception("Usuario no autenticado");

      final response = await http.get(
        Uri.parse('$_baseUrl/notificaciones/no-leidas/count'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return int.parse(response.body);
      } else {
        print("Error ${response.statusCode}: ${response.body}");
        throw Exception("Error al obtener el conteo de no leídas");
      }
    } catch (e) {
      print("Error en fetchUnreadCount: $e");
      rethrow;
    }
  }

  /// Marcar como leída una notificación
  Future<bool> markAsRead(int id) async {
    try {
      final token = await storage.read(key: "token");
      if (token == null) throw Exception("Usuario no autenticado");

      final response = await http.put(
        Uri.parse('$_baseUrl/notificaciones/$id/read'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 204) {
        return true;
      } else {
        print("Error ${response.statusCode}: ${response.body}");
        return false;
      }
    } catch (e) {
      print("Error en markAsRead: $e");
      rethrow;
    }
  }
}
