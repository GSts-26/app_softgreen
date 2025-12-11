import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart';
import 'package:softgreen/models/response/SensorDetails.dart';
import 'package:softgreen/models/response/SensorResponse.dart';

class Sensorservice {
  final String _baseUrl = Env.apiUrl; 
  final storage = const FlutterSecureStorage();

  Future<List<SensorResponse>> fetchSensors() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/sensor'),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> sensorListJson = json.decode(response.body);
      return sensorListJson
          .map((json) => SensorResponse.fromJson(json))
          .toList();
    } else {
      throw Exception('Error al cargar los sensores: ${response.statusCode}');
    }
  }

  Future<SensorDetailDTO> fetchSensorDetails(int sensorId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/sensor/$sensorId'),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> sensorJson = json.decode(response.body);
      return SensorDetailDTO.fromJson(sensorJson);
    } else {
      throw Exception('Error al cargar los detalles del sensor: ${response.statusCode}');
    }
  }

  
}