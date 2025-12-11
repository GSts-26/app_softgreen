import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:softgreen/models/response/SensorDetails.dart';
import 'package:softgreen/services/SensorService.dart';

class PantallaDetallesSensor extends StatelessWidget {
  final String sensorId;

  const PantallaDetallesSensor({super.key, required this.sensorId});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Detalles del Sensor',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.white,
        primaryColor: const Color.fromRGBO(87, 138, 110, 1),
        colorScheme: ColorScheme.light(
          primary: const Color.fromRGBO(87, 138, 110, 1),
          secondary: const Color.fromRGBO(64, 64, 64, 1),
          surface: Colors.white,
        ),
      ),
      home: SensorDetailScreen(sensorId: sensorId),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SensorDetailScreen extends StatefulWidget {
  final String sensorId;

  const SensorDetailScreen({super.key, required this.sensorId});

  @override
  State<SensorDetailScreen> createState() => _SensorDetailScreenState();
}

class _SensorDetailScreenState extends State<SensorDetailScreen> {
  final Sensorservice _service = Sensorservice();
  SensorDetailDTO? sensorDetail;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarDetallesSensor();
  }

  Future<void> cargarDetallesSensor() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await _service.fetchSensorDetails(
        int.parse(widget.sensorId),
      );
      setState(() {
        sensorDetail = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error cargando detalles del sensor: $e');
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color.fromRGBO(64, 64, 64, 1),
          ),
          onPressed: () => context.go("/sensores"),
        ),
        title: Text(
          sensorDetail?.nombre ?? 'Sensor',
          style: GoogleFonts.manrope(
            textStyle: const TextStyle(
              color: Color.fromRGBO(64, 64, 64, 1),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : sensorDetail == null
          ? Center(
              child: Text(
                'No se pudieron cargar los detalles',
                style: GoogleFonts.inter(
                  textStyle: const TextStyle(
                    color: Color.fromRGBO(165, 165, 171, 1),
                    fontSize: 16,
                  ),
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: cargarDetallesSensor,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detalles del Sensor',
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(154, 155, 161, 1),
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Card de detalles
                    Container(
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(233, 231, 234, 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sensor Details',
                            style: GoogleFonts.manrope(
                              textStyle: const TextStyle(
                                color: Color.fromRGBO(64, 64, 64, 1),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            height: 1,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color.fromRGBO(165, 165, 171, 0.3),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sensorDetail!.nombre,
                                      style: GoogleFonts.inter(
                                        textStyle: const TextStyle(
                                          color: Color.fromRGBO(64, 64, 64, 1),
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Text(
                                          'Fecha de instalación: ',
                                          style: GoogleFonts.inter(
                                            textStyle: const TextStyle(
                                              color: Color.fromRGBO(
                                                165,
                                                165,
                                                171,
                                                1,
                                              ),
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          _formatDate(
                                            sensorDetail!.diaInstalacion,
                                          ),
                                          style: GoogleFonts.inter(
                                            textStyle: const TextStyle(
                                              color: Color.fromRGBO(
                                                64,
                                                64,
                                                64,
                                                1,
                                              ),
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          'Última medición: ',
                                          style: GoogleFonts.inter(
                                            textStyle: const TextStyle(
                                              color: Color.fromRGBO(
                                                165,
                                                165,
                                                171,
                                                1,
                                              ),
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          sensorDetail!.ultimoDatoMedido,
                                          style: GoogleFonts.inter(
                                            textStyle: const TextStyle(
                                              color: Color.fromRGBO(
                                                64,
                                                64,
                                                64,
                                                1,
                                              ),
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: sensorDetail!.estadoOnline
                                          ? const Color.fromRGBO(
                                              87,
                                              138,
                                              110,
                                              1,
                                            )
                                          : const Color.fromRGBO(
                                              165,
                                              165,
                                              171,
                                              1,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    sensorDetail!.estadoOnline
                                        ? 'Activo'
                                        : 'Inactivo',
                                    style: GoogleFonts.inter(
                                      textStyle: TextStyle(
                                        color: sensorDetail!.estadoOnline
                                            ? const Color.fromRGBO(
                                                87,
                                                138,
                                                110,
                                                1,
                                              )
                                            : const Color.fromRGBO(
                                                165,
                                                165,
                                                171,
                                                1,
                                              ),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Gráfica de datos históricos
                    Text(
                      'Historical Data',
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(154, 155, 161, 1),
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Container(
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(233, 231, 234, 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(20),
                      height: 300,
                      child: sensorDetail!.datosHistoricos.isEmpty
                          ? Center(
                              child: Text(
                                'No hay datos históricos',
                                style: GoogleFonts.inter(
                                  textStyle: const TextStyle(
                                    color: Color.fromRGBO(165, 165, 171, 1),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            )
                          : LineChart(
                              LineChartData(
                                gridData: FlGridData(
                                  show: true,
                                  drawVerticalLine: false,
                                  horizontalInterval: 1,
                                  getDrawingHorizontalLine: (value) {
                                    return FlLine(
                                      color: Color.fromRGBO(165, 165, 171, 0.2),
                                      strokeWidth: 1,
                                    );
                                  },
                                ),
                                titlesData: FlTitlesData(
                                  show: true,
                                  rightTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  topTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 30,
                                      interval: 1,
                                      getTitlesWidget: (value, meta) {
                                        if (value.toInt() >= 0 &&
                                            value.toInt() <
                                                sensorDetail!
                                                    .datosHistoricos
                                                    .length) {
                                          final date = sensorDetail!
                                              .datosHistoricos[value.toInt()]
                                              .tiempo;
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 8.0,
                                            ),
                                            child: Text(
                                              '${date.day}/${date.month}',
                                              style: GoogleFonts.inter(
                                                textStyle: const TextStyle(
                                                  color: Color.fromRGBO(
                                                    165,
                                                    165,
                                                    171,
                                                    1,
                                                  ),
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        return const Text('');
                                      },
                                    ),
                                  ),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 40,
                                      getTitlesWidget: (value, meta) {
                                        return Text(
                                          value.toInt().toString(),
                                          style: GoogleFonts.inter(
                                            textStyle: const TextStyle(
                                              color: Color.fromRGBO(
                                                165,
                                                165,
                                                171,
                                                1,
                                              ),
                                              fontSize: 10,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                borderData: FlBorderData(show: false),
                                minX: 0,
                                maxX: (sensorDetail!.datosHistoricos.length - 1)
                                    .toDouble(),
                                minY: 0,
                                maxY: _getMaxY(),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: _getSpots(),
                                    isCurved: true,
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color.fromRGBO(87, 138, 110, 1),
                                        Color.fromRGBO(87, 138, 110, 0.7),
                                      ],
                                    ),
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: FlDotData(
                                      show: true,
                                      getDotPainter:
                                          (spot, percent, barData, index) {
                                            return FlDotCirclePainter(
                                              radius: 4,
                                              color: Colors.white,
                                              strokeWidth: 2,
                                              strokeColor: const Color.fromRGBO(
                                                87,
                                                138,
                                                110,
                                                1,
                                              ),
                                            );
                                          },
                                    ),
                                    belowBarData: BarAreaData(
                                      show: true,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromRGBO(87, 138, 110, 0.3),
                                          Color.fromRGBO(87, 138, 110, 0.05),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  List<FlSpot> _getSpots() {
    return sensorDetail!.datosHistoricos
        .asMap()
        .entries
        .map((entry) => FlSpot(entry.key.toDouble(), entry.value.valor))
        .toList();
  }

  double _getMaxY() {
    if (sensorDetail!.datosHistoricos.isEmpty) return 10;
    final maxValue = sensorDetail!.datosHistoricos
        .map((e) => e.valor)
        .reduce((a, b) => a > b ? a : b);
    return (maxValue * 1.2).ceilToDouble();
  }
}
