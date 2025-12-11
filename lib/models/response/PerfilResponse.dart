class PerfilResponse {
  final String nombre;
  final int telefono;
  final String correoOpcional;

  PerfilResponse({
    required this.nombre,
    required this.telefono,
    required this.correoOpcional,
  });

  factory PerfilResponse.fromJson(Map<String, dynamic> json) {
    return PerfilResponse(
      nombre: json['nombre'],
      telefono: json['telefono'],
      correoOpcional: json['correoOpcional'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'telefono': telefono,
      'correoOpcional': correoOpcional,
    };
  }
}
