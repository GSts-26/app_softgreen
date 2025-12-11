class NotificacionResponse {
  final int idNotificacion;
  final String titulo;
  final String contenido;
  final bool leida;
  final DateTime fechaCreacion;
  final String tipo; // tu enum mapeado como String

  NotificacionResponse({
    required this.idNotificacion,
    required this.titulo,
    required this.contenido,
    required this.leida,
    required this.fechaCreacion,
    required this.tipo,
  });

  factory NotificacionResponse.fromJson(Map<String, dynamic> json) {
    return NotificacionResponse(
      idNotificacion: json["idNotificacion"],
      titulo: json["titulo"],
      contenido: json["contenido"],
      leida: json["leida"],
      fechaCreacion: DateTime.parse(json["fechaCreacion"]),
      tipo: json["tipo"],
    );
  }
}
