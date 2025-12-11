import 'dart:convert';

class FCMToken {
  final String token;

  // Constructor
  FCMToken({
    required this.token,
  });

  // Método para serializar el objeto a JSON (Map<String, dynamic>)
  Map<String, dynamic> toJson() {
    return {
      'token': token,
    };
  }

  // Convierte el Map a una cadena JSON, lista para ser enviada en el cuerpo de la petición.
  String toJsonString() {
    return json.encode(toJson());
  }
}