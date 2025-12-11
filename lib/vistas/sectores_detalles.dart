import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';
import 'package:softgreen/models/response/SectorResponseDetails.dart';
import 'package:softgreen/models/response/SensorResponse.dart';
import 'package:softgreen/services/SectorService.dart';

class PantallaSectoresDetalles extends StatefulWidget {
  final int sectorId;
  final String sectorNombre;

  const PantallaSectoresDetalles({
    super.key,
    required this.sectorId,
    required this.sectorNombre,
  });

  @override
  State<PantallaSectoresDetalles> createState() => _PantallaSensoresState();
}

class _PantallaSensoresState extends State<PantallaSectoresDetalles> {
  late SectorService _sectorService;
  late Future<SectorResponseDetails> _sectorDetailsFuture;
  int _selectedTabIndex = 0;
  late PageController _pageController;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _sectorService = SectorService();
    _sectorDetailsFuture = _sectorService.fetchSectorDetails(widget.sectorId);
    _pageController = PageController(initialPage: 0);
    _selectedDate = DateTime.now();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SectorResponseDetails>(
      future: _sectorDetailsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        }

        final sectorDetails = snapshot.data!;

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(87, 138, 110, 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: SafeArea(
                  bottom: false,
                  child: Row(
                    children: [
                      // Back arrow
                      GestureDetector(
                        onTap: () => context.go('/sectores'),
                        child: Container(
                          padding: EdgeInsets.all(8),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      // Center title
                      Expanded(
                        child: Center(
                          child: Column(
                            children: [
                              Text(
                                'Campo',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                sectorDetails.nombre,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Plus button
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Icon(
                          Icons.add,
                          color: Color(0xFF4CAF50),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Navigation tabs
              Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavButton(0, 'Resumen', sectorDetails),
                    _buildNavButton(1, 'Datos del Sensor', sectorDetails),
                    _buildNavButton(2, 'Clima', sectorDetails),
                    _buildNavButton(3, 'Programación', sectorDetails),
                    _buildNavButton(4, 'Ajustes', sectorDetails),
                  ],
                ),
              ),

              // Content area with PageView
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: [
                    _buildResumenTab(sectorDetails),
                    _buildSensorDataTab(sectorDetails),
                    _buildClimaTab(),
                    _buildProgramacionTab(sectorDetails),
                    _buildAjustesTab(sectorDetails),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavButton(
    int index,
    String label,
    SectorResponseDetails sectorDetails,
  ) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? Color(0xFF4CAF50) : Colors.grey[200],
        ),
        child: Icon(
          _getTabIcon(index),
          color: isSelected ? Colors.white : Colors.grey,
          size: 20,
        ),
      ),
    );
  }

  IconData _getTabIcon(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.sensors;
      case 2:
        return Icons.cloud;
      case 3:
        return Icons.calendar_today;
      case 4:
        return Icons.settings;
      default:
        return Icons.help;
    }
  }

  // Resumen Tab
  Widget _buildResumenTab(SectorResponseDetails sectorDetails) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Estado de humedad
          Text(
            'Estado de humedad del suelo',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 12),
          Divider(color: Colors.grey[300], height: 1),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Text(
              sectorDetails.estadoHumedad,
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF4CAF50),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 32),

          // Eventos
          Text(
            'Eventos',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 12),
          Divider(color: Colors.grey[300], height: 1),
          SizedBox(height: 16),

          // Fecha actual
          Text(
            DateFormat('dd MMMM yyyy', 'es_ES').format(DateTime.now()),
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16),

          // Lista de eventos
          if (sectorDetails.eventos.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'No hay riegos programados para hoy',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: sectorDetails.eventos.length,
              itemBuilder: (context, index) {
                final evento = sectorDetails.eventos[index];
                return _buildEventoCard(evento);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildEventoCard(ProgramacionRiegoResponse evento) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFF4CAF50).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.opacity,
              color: Color(0xFF4CAF50),
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riego programado',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '${evento.horaInicio} - ${evento.duracionMinutos} minutos',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        ],
      ),
    );
  }

  // Datos del Sensor Tab
  Widget _buildSensorDataTab(SectorResponseDetails sectorDetails) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          if (sectorDetails.sensores.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No hay sensores disponibles',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: sectorDetails.sensores.length,
              itemBuilder: (context, index) {
                final sensor = sectorDetails.sensores[index];
                return _buildSensorCard(sensor);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildSensorCard(SensorResponse sensor) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sensor.nombre,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      sensor.tipo,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: sensor.estado
                      ? Color(0xFF4CAF50).withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  sensor.estado ? 'Activo' : 'Inactivo',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: sensor.estado ? Color(0xFF4CAF50) : Colors.red,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Divider(color: Colors.grey[200], height: 1),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Última lectura:',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                sensor.ultimaLectura,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Clima Tab
  Widget _buildClimaTab() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '🌤️',
              style: TextStyle(fontSize: 80),
            ),
            SizedBox(height: 20),
            Text(
              'Información de clima próximamente',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Programación Tab
  Widget _buildProgramacionTab(SectorResponseDetails sectorDetails) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          // Calendar
          _buildCalendar(),
          SizedBox(height: 30),

          // Riegos programados para el día seleccionado
          Text(
            'Riegos para ${DateFormat('dd MMMM', 'es_ES').format(_selectedDate!)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16),

          if (_getRiegosForDate(sectorDetails.eventos, _selectedDate!).isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'No hay riegos programados',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _getRiegosForDate(sectorDetails.eventos, _selectedDate!)
                  .length,
              itemBuilder: (context, index) {
                final riego = _getRiegosForDate(
                  sectorDetails.eventos,
                  _selectedDate!,
                )[index];
                return _buildRiegoDetailCard(riego);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    final now = DateTime.now();
    final firstDay = DateTime(now.year, now.month, 1);
    final lastDay = DateTime(now.year, now.month + 1, 0);
    final previousMonthLastDay = DateTime(now.year, now.month, 0);
    final daysInPrevMonth = previousMonthLastDay.day;
    final firstWeekday = firstDay.weekday;

    final days = <DateTime>[];

    // Días del mes anterior
    for (int i = firstWeekday - 1; i > 0; i--) {
      days.add(DateTime(now.year, now.month - 1, daysInPrevMonth - i + 1));
    }

    // Días del mes actual
    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(now.year, now.month, i));
    }

    // Días del próximo mes
    final remainingDays = 42 - days.length;
    for (int i = 1; i <= remainingDays; i++) {
      days.add(DateTime(now.year, now.month + 1, i));
    }

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Text(
            DateFormat('MMMM yyyy', 'es_ES').format(now),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16),

          // Días de la semana
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['L', 'M', 'X', 'J', 'V', 'S', 'D']
                .map((day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          SizedBox(height: 12),

          // Grid de días
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: days.length,
            itemBuilder: (context, index) {
              final day = days[index];
              final isCurrentMonth = day.month == now.month;
              final isSelected = _isSameDay(day, _selectedDate);
              final isToday = _isSameDay(day, DateTime.now());

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDate = day;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Color(0xFF4CAF50)
                        : isToday
                            ? Color(0xFF4CAF50).withOpacity(0.2)
                            : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isToday && !isSelected
                        ? Border.all(color: Color(0xFF4CAF50), width: 2)
                        : null,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          day.day.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isCurrentMonth
                                ? isSelected
                                    ? Colors.white
                                    : Colors.black
                                : Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRiegoDetailCard(ProgramacionRiegoResponse riego) {
    return GestureDetector(
      onTap: () {
        _showRiegoDetailsModal(riego);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xFF4CAF50).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.schedule,
                color: Color(0xFF4CAF50),
                size: 24,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riego a las ${riego.horaInicio}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Duración: ${riego.duracionMinutos} minutos',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  // Ajustes Tab
  Widget _buildAjustesTab(SectorResponseDetails sectorDetails) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ajustes del campo',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 24),

          // Información del sector
          _buildAjusteItem(
            title: 'Nombre del sector',
            value: sectorDetails.nombre,
          ),
          _buildAjusteItem(
            title: 'Tipo de cultivo',
            value: sectorDetails.tipoCultivo,
          ),
          _buildAjusteItem(
            title: 'ID Sector',
            value: sectorDetails.sectorId.toString(),
          ),
          SizedBox(height: 24),

          // Botón de editar
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                // Ir a pantalla de editar
              },
              icon: Icon(Icons.edit),
              label: Text('Editar información del campo'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4CAF50),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAjusteItem({required String title, required String value}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods
  void _showRiegoDetailsModal(ProgramacionRiegoResponse riego) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Detalles del riego',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              _buildDetailRow('Hora de inicio', riego.horaInicio),
              _buildDetailRow(
                'Duración',
                '${riego.duracionMinutos} minutos',
              ),
              _buildDetailRow(
                'Fecha',
                DateFormat('dd MMMM yyyy', 'es_ES')
                    .format(riego.fechaProgramada),
              ),
              _buildDetailRow(
                'Riego predictivo',
                riego.riegoPredictivo ? 'Sí' : 'No',
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Cerrar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime day1, DateTime? day2) {
    if (day2 == null) return false;
    return day1.year == day2.year &&
        day1.month == day2.month &&
        day1.day == day2.day;
  }

  List<ProgramacionRiegoResponse> _getRiegosForDate(
    List<ProgramacionRiegoResponse> eventos,
    DateTime date,
  ) {
    return eventos
        .where((evento) =>
            evento.fechaProgramada.year == date.year &&
            evento.fechaProgramada.month == date.month &&
            evento.fechaProgramada.day == date.day)
        .toList();
  }
}
