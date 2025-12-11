class PerfilUpdate {
  final String nombre;
  final String correoOpcional;
  final int telefono;

  PerfilUpdate({
    required this.nombre,
    required this.correoOpcional,
    required this.telefono,
  });

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'correoOpcional': correoOpcional,
      'telefono': telefono,
    };
  }
}
