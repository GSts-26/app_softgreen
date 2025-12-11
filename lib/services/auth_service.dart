import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:softgreen/env.dart';
import 'package:softgreen/models/request/FCMToken.dart';
import 'package:softgreen/models/response/PerfilResponse.dart';
import 'package:softgreen/models/response/PerfilUpdate.dart';

class AuthService {
  final String _baseUrl = Env.apiUrl; 
  final storage = const FlutterSecureStorage();

  Future<bool> login(String telefono, String password) async {
    final url = Uri.parse("$_baseUrl/Auth/login");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "numberPhone": telefono,
        "pin": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final token = data["token"];
      
      // Guardar token de manera segura
      await storage.write(key: "token", value: token);

      print("Token guardado: $token");

      return true;
    } else {
      print("Error: ${response.body}");
      return false;
    }
  }

  Future<bool> token(FCMToken fcmToken) async {
    final url = Uri.parse("$_baseUrl/Auth/token");
    final token = await getToken();

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: fcmToken.toJsonString(),
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      print("Error: ${response.body}");
      return false;
    }

  }
  Future<PerfilResponse> getProfile() async {
    final url = Uri.parse("$_baseUrl/Auth/perfil");
    final token = await getToken();

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return PerfilResponse.fromJson(data);
    } else {
      throw Exception("Failed to load profile");
    }
  }

  Future<bool> updateProfile(PerfilUpdate perfilUpdate) async {
    final url = Uri.parse("$_baseUrl/actualizar");
    final token = await getToken();

    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(perfilUpdate.toJson()),
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      print("Error: ${response.body}");
      return false;
    }
  }
  
  Future<String?> getToken() async {
    return await storage.read(key: "token");
  }

  Future<void> logout() async {
    await storage.delete(key: "token");
  }
}