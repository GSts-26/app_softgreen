import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';
import 'package:softgreen/models/response/SensorResponse.dart';

class SectorResponseDetails {
  final int sectorId;
  final String nombre;
  final int? idCultivo; // Make it nullable just in case, or required if sure
  final String tipoCultivo;
  final String estadoHumedad;
  final List<ProgramacionRiegoResponse> eventos;
  final List<SensorResponse> sensores;
  final String? modoUmbrales;
  final double? humedadMinManual;
  final double? humedadMaxManual;

  SectorResponseDetails({
    required this.sectorId,
    required this.nombre,
    this.idCultivo,
    required this.tipoCultivo,
    required this.estadoHumedad,
    required this.eventos,
    required this.sensores,
    this.modoUmbrales,
    this.humedadMinManual,
    this.humedadMaxManual,
  });

  factory SectorResponseDetails.fromJson(Map<String, dynamic> json) {
    return SectorResponseDetails(
      sectorId: json['sectorId'],
      nombre: json['nombre'],
      idCultivo: json['idCultivo'],
      tipoCultivo: json['tipoCultivo'],
      estadoHumedad: json['estadoHumedad'],
      eventos: (json['eventos'] as List<dynamic>)
          .map((e) => ProgramacionRiegoResponse.fromJson(e))
          .toList(),
      sensores: (json['sensores'] as List<dynamic>)
          .map((e) => SensorResponse.fromJson(e))
          .toList(),
      modoUmbrales: json['modoUmbrales'],
      humedadMinManual: json['humedadMinManual']?.toDouble(),
      humedadMaxManual: json['humedadMaxManual']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sectorId': sectorId,
      'nombre': nombre,
      'idCultivo': idCultivo,
      'tipoCultivo': tipoCultivo,
      'estadoHumedad': estadoHumedad,
      'eventos': eventos.map((e) => e.toJson()).toList(),
      'sensores': sensores.map((e) => e.toJson()).toList(),
      'modoUmbrales': modoUmbrales,
      'humedadMinManual': humedadMinManual,
      'humedadMaxManual': humedadMaxManual,
    };
  }
}
