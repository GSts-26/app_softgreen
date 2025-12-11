class HistoricalDataPoint {
  final DateTime tiempo;
  final double valor;

  HistoricalDataPoint({
    required this.tiempo,
    required this.valor,
  });

  factory HistoricalDataPoint.fromJson(Map<String, dynamic> json) {
    return HistoricalDataPoint(
      tiempo: DateTime.parse(json['tiempo']),
      valor: json['valor']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tiempo': tiempo.toIso8601String(),
      'valor': valor,
    };
  }
}
