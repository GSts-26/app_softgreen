// Enum para ModoUmbrales
enum ModoUmbrales {
  manual,
  automatico;

  String get value {
    switch (this) {
      case ModoUmbrales.manual:
        return 'manual';
      case ModoUmbrales.automatico:
        return 'automatico';
    }
  }

  static ModoUmbrales fromString(String value) {
    return ModoUmbrales.values.firstWhere(
      (e) => e.value == value.toLowerCase(),
      orElse: () => ModoUmbrales.manual,
    );
  }
}

// Request model
class SectorRequest {
  final String nombre;
  final int idCultivo;
  final ModoUmbrales modoUmbrales;
  final double? humedadMinManual;
  final double? humedadMaxManual;

  SectorRequest({
    required this.nombre,
    required this.idCultivo,
    required this.modoUmbrales,
    this.humedadMinManual,
    this.humedadMaxManual,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'nombre': nombre,
      'idCultivo': idCultivo,
      'modoUmbrales': modoUmbrales.value,
    };

    // Solo incluir humedadMinManual y humedadMaxManual si modoUmbrales es manual
    if (modoUmbrales == ModoUmbrales.manual) {
      if (humedadMinManual != null) {
        data['humedadMinManual'] = humedadMinManual;
      }
      if (humedadMaxManual != null) {
        data['humedadMaxManual'] = humedadMaxManual;
      }
    }

    return data;
  }
}