import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart';
import 'package:softgreen/models/request/ProgramacionRiegoRequest.dart';
import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';

class ProgramacionService {
  final String _baseUrl = Env.apiUrl;
  final storage = const FlutterSecureStorage();

  Future<void> createProgramacionRiego(
    ProgramacionRiegoRequest request,
  ) async {
    final url = Uri.parse('$_baseUrl/programacion-riego');
    final token = await storage.read(key: 'token');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(request.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return;
    } else {
      throw Exception('Failed to create Programacion Riego: ${response.body}');
    }
  }

  Future<List<ProgramacionRiegoResponse>> getProgramacionesRiego() async {
    final url = Uri.parse('$_baseUrl/programacion-riego');
    final token = await storage.read(key: 'token');
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      final List<dynamic> responseData = jsonDecode(response.body);
      return responseData
          .map((data) => ProgramacionRiegoResponse.fromJson(data))
          .toList();
    } else {
      throw Exception('Failed to load Programaciones Riego: ${response.body}');
    }
  }

  Future<void> actualizarProgramacion(
    int id,
    ProgramacionRiegoRequest request,
  ) async {
    final url = Uri.parse('$_baseUrl/programacion-riego/$id');
    final token = await storage.read(key: 'token');
    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 204) {
      return;
    } else if (response.statusCode == 404) {
      throw Exception('Programación no encontrada');
    } else if (response.statusCode == 403) {
      throw Exception('No se puede modificar una programación ya ejecutada');
    } else {
      throw Exception('Error al actualizar: ${response.body}');
    }
  }

  Future<void> eliminarProgramacion(int id) async {
    final url = Uri.parse('$_baseUrl/programacion-riego/$id');
    final token = await storage.read(key: 'token');
    final response = await http.delete(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 204) {
      return;
    } else if (response.statusCode == 404) {
      throw Exception('Programación no encontrada');
    } else if (response.statusCode == 403) {
      throw Exception('No se puede eliminar una programación ya ejecutada');
    } else {
      throw Exception('Error al eliminar: ${response.body}');
    }
  }
}
