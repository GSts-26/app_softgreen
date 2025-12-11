class SectorResponse {
  final int sectorId;
  final String nombre;
  final String cultivo;

  SectorResponse({
    required this.sectorId,
    required this.nombre,
    required this.cultivo,
  });

  factory SectorResponse.fromJson(Map<String, dynamic> json) {
    return SectorResponse(
      sectorId: json['sectorId'],
      nombre: json['nombre'],
      cultivo: json['cultivo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sectorId': sectorId,
      'nombre': nombre,
      'cultivo': cultivo,
    };
  }
}
