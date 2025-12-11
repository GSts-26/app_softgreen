import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart';
import 'package:softgreen/models/request/ProgramacionRiegoRequest.dart';
import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';

class SectorService {
  final String _baseUrl = Env.apiUrl; 
  final storage = const FlutterSecureStorage();

  Future<ProgramacionRiegoRequest> createProgramacionRiego(ProgramacionRiegoRequest request) async {
    final url = Uri.parse('$_baseUrl/programacion_riego');
    final token = await storage.read(key: 'token');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(request.toJson()),
    );
    if (response.statusCode == 201) {
      final responseData = jsonDecode(response.body);
      return ProgramacionRiegoRequest.fromJson(responseData);
    } else {
      throw Exception('Failed to create Programacion Riego: ${response.body}');
    }
  }

  Future<List<ProgramacionRiegoResponse>> getProgramacionesRiego() async {
    final url = Uri.parse('$_baseUrl/programacion_riego');
    final token = await storage.read  (key: 'token');
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application  /json',   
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
}