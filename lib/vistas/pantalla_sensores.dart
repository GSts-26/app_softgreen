import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/response/SensorResponse.dart';
import 'package:softgreen/services/SensorService.dart';

class PantallaSensores extends StatelessWidget {
  const PantallaSensores({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sensores App',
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
      home: const SensorsListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SensorsListScreen extends StatefulWidget {
  const SensorsListScreen({super.key});

  @override
  State<SensorsListScreen> createState() => _SensorsListScreenState();
}

class _SensorsListScreenState extends State<SensorsListScreen> {
  final Sensorservice _service = Sensorservice();
  List<SensorResponse> sensores = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarSensores();
  }

  Future<void> cargarSensores() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await _service.fetchSensors();
      setState(() {
        sensores = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error cargando sensores: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  'Sensores',
                  style: GoogleFonts.manrope(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(64, 64, 64, 1),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () => context.go("/home"),
              customBorder: const CircleBorder(),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(233, 231, 234, 1),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: cargarSensores,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      '${sensores.length} Sensores',
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(154, 155, 161, 1),
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ...sensores.map((sensor) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: SensorCard(sensor: sensor),
                      );
                    }).toList(),
                  ],
                ),
              ),
      ),
    );
  }
}

class SensorCard extends StatelessWidget {
  final SensorResponse sensor;

  const SensorCard({super.key, required this.sensor});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(233, 231, 234, 1),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header con icono, nombre y menú
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(196, 208, 203, 1),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.sensors, color: Colors.white, size: 20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  sensor.nombre,
                  style: GoogleFonts.manrope(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(64, 64, 64, 1),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Icon(
                Icons.more_vert,
                color: Color.fromRGBO(154, 155, 161, 1),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 1,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 8),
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
          const SizedBox(height: 12),

          // Tipo, lectura, fecha y estado
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sensor.tipo,
                      style: GoogleFonts.manrope(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(64, 64, 64, 1),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sensor.ultimaLectura,
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(165, 165, 171, 1),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatDate(DateTime.now()),
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(165, 165, 171, 1),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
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
                      color: sensor.estado
                          ? const Color.fromRGBO(87, 138, 110, 1)
                          : const Color.fromRGBO(165, 165, 171, 1),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    sensor.estado ? 'Activo' : 'Inactivo',
                    style: GoogleFonts.inter(
                      textStyle: TextStyle(
                        color: sensor.estado
                            ? const Color.fromRGBO(87, 138, 110, 1)
                            : const Color.fromRGBO(165, 165, 171, 1),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(
            height: 1,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 8),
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
          const SizedBox(height: 12),

          // Botones
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    context.go('/sectores');
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: Color.fromRGBO(64, 64, 64, 1),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Sector',
                        style: GoogleFonts.inter(
                          textStyle: const TextStyle(
                            color: Color.fromRGBO(64, 64, 64, 1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 20,
                color: Color.fromRGBO(165, 165, 171, 0.3),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    context.go('/sensor/${sensor.idSensor}');
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color.fromRGBO(64, 64, 64, 1),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Ver',
                        style: GoogleFonts.inter(
                          textStyle: const TextStyle(
                            color: Color.fromRGBO(64, 64, 64, 1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

}
