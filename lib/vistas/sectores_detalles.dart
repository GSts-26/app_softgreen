import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/request/sector_request.dart';
import 'package:softgreen/models/request/ProgramacionRiegoRequest.dart';
import 'package:softgreen/models/response/ProgramacionRiegoResponse.dart';
import 'package:softgreen/models/response/SectorResponseDetails.dart';
import 'package:softgreen/models/response/SensorResponse.dart';
import 'package:softgreen/services/SectorService.dart';
import 'package:softgreen/vistas/pantalla_reportes.dart';
import 'package:softgreen/services/ProgramacionService.dart';

const Color verdeP = Color.fromRGBO(87, 138, 110, 1);
const Color negro = Color.fromRGBO(64, 64, 64, 1);
const Color gris = Color.fromRGBO(165, 165, 171, 1);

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

  void _refreshDetails() {
    setState(() {
      _sectorDetailsFuture = _sectorService.fetchSectorDetails(widget.sectorId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SectorResponseDetails>(
      future: _sectorDetailsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Error: ${snapshot.error}')),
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
                  color: verdeP,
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
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                sectorDetails.nombre,
                                style: GoogleFonts.manrope(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Calendar Button (New)
                      GestureDetector(
                        onTap: () {
                          _showProgramacionModal(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: const Icon(
                            Icons.calendar_today,
                            color: verdeP,
                            size: 20,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      // Plus button
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const GenerarReporteScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: const Icon(Icons.add, color: verdeP, size: 20),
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
                    _AjustesTab(
                      sectorDetails: sectorDetails,
                      onUpdate: (request) async {
                        try {
                          await _sectorService.updateSector(
                            sectorDetails.sectorId,
                            request,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Sector actualizado correctamente'),
                              backgroundColor: verdeP,
                            ),
                          );
                          // Recargar detalles
                          setState(() {
                            _sectorDetailsFuture = _sectorService
                                .fetchSectorDetails(widget.sectorId);
                          });
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error al actualizar: $e')),
                          );
                        }
                      },
                    ),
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
    final todayEvents = sectorDetails.eventos.where((e) {
      final now = DateTime.now();
      return e.fechaProgramada.year == now.year &&
          e.fechaProgramada.month == now.month &&
          e.fechaProgramada.day == now.day;
    }).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Estado de humedad
          Text(
            'Estado de humedad del suelo',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: negro,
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
              style: GoogleFonts.manrope(
                fontSize: 16,
                color: verdeP,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 32),

          // Eventos
          Text(
            'Eventos',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: negro,
            ),
          ),
          SizedBox(height: 12),
          Divider(color: Colors.grey[300], height: 1),
          SizedBox(height: 16),

          // Fecha actual
          Text(
            DateFormat('dd MMMM yyyy', 'es_ES').format(DateTime.now()),
            style: GoogleFonts.manrope(
              fontSize: 14,
              color: gris,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16),

          // Lista de eventos
          if (todayEvents.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'No hay riegos programados para hoy',
                  style: GoogleFonts.manrope(color: gris, fontSize: 14),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: todayEvents.length,
              itemBuilder: (context, index) {
                final evento = todayEvents[index];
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
            child: Icon(Icons.opacity, color: Color(0xFF4CAF50), size: 20),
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
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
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
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
            Text('🌤️', style: TextStyle(fontSize: 80)),
            SizedBox(height: 20),
            Text(
              'Información de clima próximamente',
              style: GoogleFonts.manrope(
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
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: negro,
            ),
          ),
          SizedBox(height: 16),

          if (_getRiegosForDate(sectorDetails.eventos, _selectedDate!).isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'No hay riegos programados',
                  style: GoogleFonts.manrope(color: gris, fontSize: 14),
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _getRiegosForDate(
                sectorDetails.eventos,
                _selectedDate!,
              ).length,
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
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: negro,
            ),
          ),
          SizedBox(height: 16),

          // Días de la semana
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['L', 'M', 'X', 'J', 'V', 'S', 'D']
                .map(
                  (day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: gris,
                        ),
                      ),
                    ),
                  ),
                )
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
                        ? verdeP
                        : isToday
                        ? verdeP.withOpacity(0.2)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isToday && !isSelected
                        ? Border.all(color: verdeP, width: 2)
                        : null,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          day.day.toString(),
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isCurrentMonth
                                ? isSelected
                                      ? Colors.white
                                      : negro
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
        _showProgramacionModal(context, riego: riego);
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
                color: verdeP.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.schedule, color: verdeP, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riego a las ${riego.horaInicio}',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: negro,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Duración: ${riego.duracionMinutos} minutos',
                    style: GoogleFonts.manrope(fontSize: 12, color: gris),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: gris),
          ],
        ),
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
        .where(
          (evento) =>
              evento.fechaProgramada.year == date.year &&
              evento.fechaProgramada.month == date.month &&
              evento.fechaProgramada.day == date.day,
        )
        .toList();
  }

  void _showProgramacionModal(
    BuildContext context, {
    ProgramacionRiegoResponse? riego,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ProgramacionRiegoModal(
        sectorId: widget.sectorId,
        riegoExistente: riego,
        onSave: () {
          _refreshDetails();
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _AjustesTab extends StatefulWidget {
  final SectorResponseDetails sectorDetails;
  final Function(SectorRequest) onUpdate;

  const _AjustesTab({required this.sectorDetails, required this.onUpdate});

  @override
  State<_AjustesTab> createState() => _AjustesTabState();
}

class _AjustesTabState extends State<_AjustesTab> {
  late TextEditingController _nombreController;
  late TextEditingController _tipoCultivoController;
  late TextEditingController _humedadMinController;
  late TextEditingController _humedadMaxController;
  late bool _isManualMode;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(
      text: widget.sectorDetails.nombre,
    );
    _tipoCultivoController = TextEditingController(
      text: widget.sectorDetails.tipoCultivo,
    );
    _isManualMode = widget.sectorDetails.modoUmbrales == 'manual';
    _humedadMinController = TextEditingController(
      text: widget.sectorDetails.humedadMinManual?.toString() ?? '',
    );
    _humedadMaxController = TextEditingController(
      text: widget.sectorDetails.humedadMaxManual?.toString() ?? '',
    );

    _nombreController.addListener(_checkForChanges);
    _tipoCultivoController.addListener(_checkForChanges);
    _humedadMinController.addListener(_checkForChanges);
    _humedadMaxController.addListener(_checkForChanges);
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _tipoCultivoController.dispose();
    _humedadMinController.dispose();
    _humedadMaxController.dispose();
    super.dispose();
  }

  void _checkForChanges() {
    final isManual = _isManualMode;
    final originalIsManual = widget.sectorDetails.modoUmbrales == 'manual';

    bool hasChanges =
        _nombreController.text != widget.sectorDetails.nombre ||
        _tipoCultivoController.text != widget.sectorDetails.tipoCultivo ||
        isManual != originalIsManual;

    if (isManual) {
      final min = double.tryParse(_humedadMinController.text);
      final max = double.tryParse(_humedadMaxController.text);
      final originalMin = widget.sectorDetails.humedadMinManual;
      final originalMax = widget.sectorDetails.humedadMaxManual;

      if (min != originalMin || max != originalMax) {
        hasChanges = true;
      }
    }

    if (_hasChanges != hasChanges) {
      setState(() => _hasChanges = hasChanges);
    }
  }

  void _saveChanges() {
    final request = SectorRequest(
      nombre: _nombreController.text,
      idCultivo: widget.sectorDetails.idCultivo ?? 1,
      modoUmbrales: _isManualMode
          ? ModoUmbrales.manual
          : ModoUmbrales.automatico,
      humedadMinManual: _isManualMode
          ? double.tryParse(_humedadMinController.text)
          : null,
      humedadMaxManual: _isManualMode
          ? double.tryParse(_humedadMaxController.text)
          : null,
    );
    widget.onUpdate(request);
    setState(() => _hasChanges = false);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ajustes del campo',
            style: GoogleFonts.manrope(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: negro,
            ),
          ),
          const SizedBox(height: 24),

          _buildEditableField(
            label: 'Nombre del sector',
            controller: _nombreController,
            icon: Icons.grass,
          ),
          const SizedBox(height: 16),
          _buildEditableField(
            label: 'Tipo de cultivo',
            controller: _tipoCultivoController,
            icon: Icons.local_florist,
          ),
          const SizedBox(height: 24),

          // Modo Umbrales
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: verdeP.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.tune,
                            color: verdeP,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Modo umbrales',
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: negro,
                          ),
                        ),
                      ],
                    ),
                    Switch(
                      value: _isManualMode,
                      onChanged: (value) {
                        setState(() {
                          _isManualMode = value;
                          _checkForChanges();
                        });
                      },
                      activeColor: verdeP,
                    ),
                  ],
                ),
                if (_isManualMode) ...[
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Umbrales definidos',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: negro,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildEditableField(
                          label: 'Mínimo (%)',
                          controller: _humedadMinController,
                          icon: Icons.water_drop_outlined,
                          isNumeric: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildEditableField(
                          label: 'Máximo (%)',
                          controller: _humedadMaxController,
                          icon: Icons.water_drop,
                          isNumeric: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 32),

          if (_hasChanges)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveChanges,
                icon: const Icon(Icons.save),
                label: Text(
                  'Guardar Cambios',
                  style: GoogleFonts.manrope(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: verdeP,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEditableField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool isNumeric = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: gris,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
          style: GoogleFonts.manrope(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: negro,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: verdeP, size: 20),
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: verdeP),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgramacionRiegoModal extends StatefulWidget {
  final int sectorId;
  final ProgramacionRiegoResponse? riegoExistente;
  final VoidCallback onSave;

  const _ProgramacionRiegoModal({
    required this.sectorId,
    this.riegoExistente,
    required this.onSave,
  });

  @override
  State<_ProgramacionRiegoModal> createState() =>
      _ProgramacionRiegoModalState();
}

class _ProgramacionRiegoModalState extends State<_ProgramacionRiegoModal> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late TextEditingController _duracionController;
  bool _riegoPredictivo = false;
  bool _isLoading = false;
  final ProgramacionService _programacionService = ProgramacionService();

  @override
  void initState() {
    super.initState();
    if (widget.riegoExistente != null) {
      _selectedDate = widget.riegoExistente!.fechaProgramada;
      // Parse time string "HH:mm:ss" to TimeOfDay
      final timeParts = widget.riegoExistente!.horaInicio.split(':');
      _selectedTime = TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      );
      _duracionController = TextEditingController(
        text: widget.riegoExistente!.duracionMinutos.toString(),
      );
      _riegoPredictivo = widget.riegoExistente!.riegoPredictivo;
    } else {
      _selectedDate = DateTime.now();
      _selectedTime = TimeOfDay.now();
      _duracionController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _duracionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: verdeP,
              onPrimary: Colors.white,
              onSurface: negro,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: verdeP,
              onPrimary: Colors.white,
              onSurface: negro,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _delete() async {
    if (widget.riegoExistente == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Eliminar Programación',
          style: GoogleFonts.manrope(fontWeight: FontWeight.bold),
        ),
        content: Text(
          '¿Estás seguro de que deseas eliminar esta programación?',
          style: GoogleFonts.manrope(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancelar', style: GoogleFonts.manrope(color: gris)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'Eliminar',
              style: GoogleFonts.manrope(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isLoading = true);

    try {
      await _programacionService.eliminarProgramacion(
        widget.riegoExistente!.idProgramacion,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Programación eliminada'),
            backgroundColor: verdeP,
          ),
        );
        widget.onSave();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error: ${e.toString().replaceAll('Exception: ', '')}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final request = ProgramacionRiegoRequest(
        idSector: widget.sectorId,
        fechaProgramada: DateFormat('yyyy-MM-dd').format(_selectedDate),
        horaInicio:
            '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}:00',
        duracionMinutos: int.parse(_duracionController.text),
        diasActivos: [],
        riegoPredictivo: _riegoPredictivo,
      );

      if (widget.riegoExistente != null) {
        await _programacionService.actualizarProgramacion(
          widget.riegoExistente!.idProgramacion,
          request,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Programación actualizada'),
              backgroundColor: verdeP,
            ),
          );
        }
      } else {
        await _programacionService.createProgramacionRiego(request);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Programación creada'),
              backgroundColor: verdeP,
            ),
          );
        }
      }

      widget.onSave();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error: ${e.toString().replaceAll('Exception: ', '')}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20,
        left: 20,
        right: 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.riegoExistente != null
                      ? 'Editar Programación'
                      : 'Nueva Programación',
                  style: GoogleFonts.manrope(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: negro,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Fecha
            InkWell(
              onTap: () => _selectDate(context),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Fecha',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.calendar_today, color: verdeP),
                ),
                child: Text(
                  DateFormat('dd MMMM yyyy', 'es_ES').format(_selectedDate),
                  style: GoogleFonts.manrope(fontSize: 16, color: negro),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Hora
            InkWell(
              onTap: () => _selectTime(context),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Hora de Inicio',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.access_time, color: verdeP),
                ),
                child: Text(
                  _selectedTime.format(context),
                  style: GoogleFonts.manrope(fontSize: 16, color: negro),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Duración
            TextFormField(
              controller: _duracionController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Duración (minutos)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.timer, color: verdeP),
              ),
              validator: (value) {
                if (value == null || value.isEmpty)
                  return 'Ingrese la duración';
                if (int.tryParse(value) == null)
                  return 'Ingrese un número válido';
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Riego Predictivo
            SwitchListTile(
              title: Text(
                'Riego Predictivo',
                style: GoogleFonts.manrope(fontWeight: FontWeight.w600),
              ),
              value: _riegoPredictivo,
              activeColor: verdeP,
              onChanged: (val) => setState(() => _riegoPredictivo = val),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: verdeP,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        'Guardar',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            if (widget.riegoExistente != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _isLoading ? null : _delete,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Eliminar',
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
