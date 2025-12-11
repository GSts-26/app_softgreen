import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:softgreen/env.dart';
import 'package:softgreen/models/response/SectorResponseDetails.dart';
import 'package:softgreen/models/response/sector_response.dart';
import '../models/request/sector_request.dart';

class SectorService {
  final String _baseUrl = Env.apiUrl; 
  final storage = const FlutterSecureStorage();
  
  Future<bool> createSector(SectorRequest sectorRequest) async {
    try {
      final token = await storage.read(key: "token");

      if (token == null) {
        throw Exception('Usuario no autenticado');
      }

      final response = await http.post(
        Uri.parse('$_baseUrl/sector'), 
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode(sectorRequest.toJson()),
      );

      if (response.statusCode == 201) {
        return true;
      } else {
        print('Error: ${response.statusCode} - ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error al crear sector: $e');
      rethrow;
    }
  }

  Future<List<SectorResponse>> fetchSectors() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/sector'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${await storage.read(key: "token")}',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> sectorListJson = json.decode(response.body);
      return sectorListJson
          .map((json) => SectorResponse.fromJson(json))
          .toList();
    } else {
      throw Exception('Error al cargar los sectores: ${response.statusCode}');
    }
  }

Future<SectorResponseDetails> fetchSectorDetails(int sectorId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/sector/$sectorId'),
      headers: {
        'Content-Type': 'application/json',

      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> sectorJson = json.decode(response.body);
      return SectorResponseDetails.fromJson(sectorJson);
    } else {
      throw Exception('Error al cargar los detalles del sector: ${response.statusCode}');
    }
  }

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
}