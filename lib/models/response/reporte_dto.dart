class ReporteDto {
  final String tipoReporte;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String s3Url;
  final DateTime generadoEn;

  ReporteDto({
    required this.tipoReporte,
    required this.fechaInicio,
    required this.fechaFin,
    required this.s3Url,
    required this.generadoEn,
  });

  factory ReporteDto.fromJson(Map<String, dynamic> json) {
    return ReporteDto(
      tipoReporte: json['tipoReporte'],
      fechaInicio: DateTime.parse(json['fechaInicio']),
      fechaFin: DateTime.parse(json['fechaFin']),
      s3Url: json['s3Url'],
      generadoEn: DateTime.parse(json['generadoEn']),
    );
  }
}