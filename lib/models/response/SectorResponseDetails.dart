import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';
import 'package:softgreen/models/response/SensorResponse.dart';

class SectorResponseDetails {
  final int sectorId;
  final String nombre;
  final String tipoCultivo;
  final String estadoHumedad;
  final List<ProgramacionRiegoResponse> eventos;
  final List<SensorResponse> sensores;

  SectorResponseDetails({
    required this.sectorId,
    required this.nombre,
    required this.tipoCultivo,
    required this.estadoHumedad,
    required this.eventos,
    required this.sensores,
  });

  factory SectorResponseDetails.fromJson(Map<String, dynamic> json) {
    return SectorResponseDetails(
      sectorId: json['sectorId'],
      nombre: json['nombre'],
      tipoCultivo: json['tipoCultivo'],
      estadoHumedad: json['estadoHumedad'],
      eventos: (json['eventos'] as List<dynamic>)
          .map((e) => ProgramacionRiegoResponse.fromJson(e))
          .toList(),
      sensores: (json['sensores'] as List<dynamic>)
          .map((e) => SensorResponse.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sectorId': sectorId,
      'nombre': nombre,
      'tipoCultivo': tipoCultivo,
      'estadoHumedad': estadoHumedad,
      'eventos': eventos.map((e) => e.toJson()).toList(),
      'sensores': sensores.map((e) => e.toJson()).toList(),
    };
  }
}
