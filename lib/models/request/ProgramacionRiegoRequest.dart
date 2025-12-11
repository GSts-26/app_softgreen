class ProgramacionRiegoRequest {
  final int idSector;
  final String fechaProgramada; // formato: "yyyy-MM-dd"
  final String horaInicio;      // formato: "HH:mm:ss"
  final int duracionMinutos;
  final List<String> diasActivos;
  final bool riegoPredictivo;

  ProgramacionRiegoRequest({
    required this.idSector,
    required this.fechaProgramada,
    required this.horaInicio,
    required this.duracionMinutos,
    required this.diasActivos,
    required this.riegoPredictivo,
  });

  factory ProgramacionRiegoRequest.fromJson(Map<String, dynamic> json) {
    return ProgramacionRiegoRequest(
      idSector: json['idSector'],
      fechaProgramada: json['fechaProgramada'],
      horaInicio: json['horaInicio'],
      duracionMinutos: json['duracionMinutos'],
      diasActivos: List<String>.from(json['diasActivos'] ?? []),
      riegoPredictivo: json['riegoPredictivo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idSector': idSector,
      'fechaProgramada': fechaProgramada,
      'horaInicio': horaInicio,
      'duracionMinutos': duracionMinutos,
      'diasActivos': diasActivos,
      'riegoPredictivo': riegoPredictivo,
    };
  }
}
