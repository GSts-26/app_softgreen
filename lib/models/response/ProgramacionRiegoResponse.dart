class ProgramacionRiegoResponse {
  final int idProgramacion;
  final int idSector;
  final DateTime fechaProgramada; // LocalDate -> DateTime (solo fecha)
  final String horaInicio;        // LocalTime -> String (HH:mm:ss)
  final int duracionMinutos;
  final List<String> diasActivos;
  final bool riegoPredictivo;

  ProgramacionRiegoResponse({
    required this.idProgramacion,
    required this.idSector,
    required this.fechaProgramada,
    required this.horaInicio,
    required this.duracionMinutos,
    required this.diasActivos,
    required this.riegoPredictivo,
  });

  factory ProgramacionRiegoResponse.fromJson(Map<String, dynamic> json) {
    return ProgramacionRiegoResponse(
      idProgramacion: json['idProgramacion'],
      idSector: json['idSector'],
      fechaProgramada: DateTime.parse(json['fechaProgramada']),
      horaInicio: json['horaInicio'], // lo recibes como string
      duracionMinutos: json['duracionMinutos'],
      diasActivos: List<String>.from(json['diasActivos']),
      riegoPredictivo: json['riegoPredictivo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idProgramacion': idProgramacion,
      'idSector': idSector,
      'fechaProgramada': fechaProgramada.toIso8601String(),
      'horaInicio': horaInicio,
      'duracionMinutos': duracionMinutos,
      'diasActivos': diasActivos,
      'riegoPredictivo': riegoPredictivo,
    };
  }
}
