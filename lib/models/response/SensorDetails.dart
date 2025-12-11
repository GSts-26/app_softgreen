import 'package:softgreen/models/response/HistoricalDataPoint.dart';

class SensorDetailDTO {
  final int idSensor;
  final String nombre;
  final String ultimaLecturaTiempo;
  final bool estadoOnline;
  final DateTime diaInstalacion; 
  final String ultimoDatoMedido;
  final List<HistoricalDataPoint> datosHistoricos;

  SensorDetailDTO({
    required this.idSensor,
    required this.nombre,
    required this.ultimaLecturaTiempo,
    required this.estadoOnline,
    required this.diaInstalacion,
    required this.ultimoDatoMedido,
    required this.datosHistoricos,
  });

  factory SensorDetailDTO.fromJson(Map<String, dynamic> json) {
    return SensorDetailDTO(
      idSensor: json['idSensor'],
      nombre: json['nombre'],
      ultimaLecturaTiempo: json['ultimaLecturaTiempo'],
      estadoOnline: json['estadoOnline'],
      diaInstalacion: DateTime.parse(json['diaInstalacion']),
      ultimoDatoMedido: json['ultimoDatoMedido'],
      datosHistoricos: (json['datosHistoricos'] as List<dynamic>)
          .map((e) => HistoricalDataPoint.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idSensor': idSensor,
      'nombre': nombre,
      'ultimaLecturaTiempo': ultimaLecturaTiempo,
      'estadoOnline': estadoOnline,
      'diaInstalacion': diaInstalacion.toIso8601String(),
      'ultimoDatoMedido': ultimoDatoMedido,
      'datosHistoricos': datosHistoricos.map((e) => e.toJson()).toList(),
    };
  }
}
