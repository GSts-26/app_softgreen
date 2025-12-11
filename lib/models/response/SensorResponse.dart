class SensorResponse {
  final int idSensor;
  final String nombre;
  final String tipo;
  final bool estado;
  final String ultimaLectura;

  SensorResponse({
    required this.idSensor,
    required this.nombre,
    required this.tipo,
    required this.estado,
    required this.ultimaLectura,
  });

  factory SensorResponse.fromJson(Map<String, dynamic> json) {
    return SensorResponse(
      idSensor: json['idSensor'],
      nombre: json['nombre'],
      tipo: json['tipo'],
      estado: json['estado'],
      ultimaLectura: json['ultimaLectura'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idSensor': idSensor,
      'nombre': nombre,
      'tipo': tipo,
      'estado': estado,
      'ultimaLectura': ultimaLectura,
    };
  }
}
