import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/response/reporte_dto.dart';
import 'package:softgreen/services/ReportService.dart';
import 'package:intl/intl.dart';

// Colores definidos
const Color verdeP = Color.fromRGBO(87, 138, 110, 1);
const Color negro = Color.fromRGBO(64, 64, 64, 1);
const Color gris = Color.fromRGBO(165, 165, 171, 1);

class Pantalla_reportes extends StatefulWidget {
  const Pantalla_reportes({super.key});

  @override
  State<Pantalla_reportes> createState() => _Pantalla_reportesState();
}

enum ReportViewState { options, list }

class _Pantalla_reportesState extends State<Pantalla_reportes> {
  late ReportService _reportService;
  List<ReporteDto> _reportes = [];
  bool _isLoading = false;
  ReportViewState _currentState = ReportViewState.options;

  @override
  void initState() {
    super.initState();
    _reportService = ReportService();
  }

  void _navigateToGenerarReporte() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GenerarReporteScreen()),
    );
  }

  Future<void> _showUltimosReportes() async {
    setState(() {
      _currentState = ReportViewState.list;
      _isLoading = true;
    });
    try {
      final reportes = await _reportService.obtenerMisReportes();
      setState(() {
        _reportes = reportes;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
      setState(() => _isLoading = false);
    }
  }

  void _goBackToOptions() {
    setState(() {
      _currentState = ReportViewState.options;
      _reportes = []; // Optional: clear list or keep it cached
    });
  }

  @override
  Widget build(BuildContext context) {
    final isList = _currentState == ReportViewState.list;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isList ? 'Últimos informes' : 'Informes',
          style: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: negro,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: negro),
          onPressed: () {
            if (isList) {
              _goBackToOptions();
            } else {
              context.go('/configuracion');
            }
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: isList ? _buildReportesView() : _buildOptionsView(),
    );
  }

  Widget _buildOptionsView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Opción 1: Generar Informe
          _buildOptionCard(
            icon: Icons.add_circle_outline,
            title: 'Generar informe',
            subtitle: 'Crear así...',
            onTap: _navigateToGenerarReporte,
          ),
          const SizedBox(height: 16),
          // Línea divisoria
          Container(height: 1, color: Colors.grey[300]),
          const SizedBox(height: 16),
          // Opción 2: Últimos Informes
          _buildOptionCard(
            icon: Icons.history,
            title: 'Últimos informes',
            subtitle: 'Mira tus reportes...',
            onTap: _showUltimosReportes,
          ),
        ],
      ),
    );
  }

  Widget _buildReportesView() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: verdeP));
    }

    if (_reportes.isEmpty) {
      return Center(
        child: Text(
          'No hay reportes generados',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: gris,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: _reportes.map((reporte) {
        return _ReporteCard(reporte: reporte);
      }).toList(),
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: verdeP.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: verdeP, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: negro,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: gris,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
          ],
        ),
      ),
    );
  }
}

class GenerarReporteScreen extends StatefulWidget {
  const GenerarReporteScreen({super.key});

  @override
  State<GenerarReporteScreen> createState() => _GenerarReporteScreenState();
}

class _GenerarReporteScreenState extends State<GenerarReporteScreen> {
  late ReportService _reportService;
  int? _selectedSectorId;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isLoading = false;

  // Datos de ejemplo (luego obtener de la API)
  final Map<int, String> _sectores = {1: 'Tomate'};

  @override
  void initState() {
    super.initState();
    _reportService = ReportService();
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(
            context,
          ).copyWith(colorScheme: const ColorScheme.light(primary: verdeP)),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() => _startDate = date);
    }
  }

  Future<void> _selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(
            context,
          ).copyWith(colorScheme: const ColorScheme.light(primary: verdeP)),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() => _endDate = date);
    }
  }

  void _generateReport() async {
    if (_selectedSectorId == null || _startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      await _reportService.generarReportePorRango(
        userId: 1, // Obtener del usuario autenticado
        start: _startDate!,
        end: _endDate!,
      );
      if (mounted) {
        _mostrarNotificacion(
          context,
          'Reporte generado',
          'El reporte se ha generado exitosamente.',
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _mostrarNotificacion(BuildContext context, String title, String body) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 10, right: 16, left: 16),
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(seconds: 4),
        content: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4.0, right: 8.0),
                child: Icon(
                  Icons.notifications_active,
                  color: verdeP,
                  size: 24,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color.fromRGBO(50, 50, 50, 1),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      body,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color.fromRGBO(100, 100, 100, 1),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Generar Informe',
          style: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: negro,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: negro),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Crear reporte nuevo',
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: negro,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Selector de Sector
                  Text(
                    'Seleccionar Sector',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    value: _selectedSectorId,
                    items: _sectores,
                    onChanged: (value) {
                      setState(() => _selectedSectorId = value);
                    },
                    hint: 'Elige un sector',
                  ),
                  const SizedBox(height: 24),
                  // Fecha Inicio
                  Text(
                    'Fecha Inicio',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDateField(
                    label: _startDate != null
                        ? DateFormat('dd/MM/yyyy').format(_startDate!)
                        : 'Selecciona fecha inicio',
                    onTap: _selectStartDate,
                  ),
                  const SizedBox(height: 24),
                  // Fecha Fin
                  Text(
                    'Fecha Fin',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDateField(
                    label: _endDate != null
                        ? DateFormat('dd/MM/yyyy').format(_endDate!)
                        : 'Selecciona fecha fin',
                    onTap: _selectEndDate,
                  ),
                ],
              ),
            ),
          ),
          // Bottom Bar
          Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _generateReport,
                style: ElevatedButton.styleFrom(
                  backgroundColor: verdeP,
                  disabledBackgroundColor: Colors.grey[300],
                  padding: const EdgeInsets.symmetric(vertical: 14),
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
                        'Ejecutar Informe',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required int? value,
    required Map<int, String> items,
    required ValueChanged<int?> onChanged,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        color: Colors.grey[50],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButton<int>(
        value: value,
        hint: Text(hint, style: GoogleFonts.inter(color: Colors.grey[400])),
        isExpanded: true,
        underline: const SizedBox(),
        onChanged: onChanged,
        items: items.entries
            .map(
              (entry) => DropdownMenuItem(
                value: entry.key,
                child: Text(
                  entry.value,
                  style: GoogleFonts.inter(color: negro),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildDateField({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
          color: Colors.grey[50],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: label.startsWith('Selecciona')
                    ? Colors.grey[400]
                    : negro,
              ),
            ),
            const Icon(Icons.calendar_today, color: verdeP, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ReporteCard extends StatelessWidget {
  final ReporteDto reporte;

  const _ReporteCard({required this.reporte});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey[100]!,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: verdeP.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.description, color: verdeP, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reporte.tipoReporte,
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: negro,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${DateFormat('dd/MM/yyyy').format(reporte.fechaInicio)} - ${DateFormat('dd/MM/yyyy').format(reporte.fechaFin)}',
                  style: GoogleFonts.inter(fontSize: 12, color: gris),
                ),
                const SizedBox(height: 4),
                Text(
                  'Generado: ${DateFormat('dd/MM/yyyy HH:mm').format(reporte.generadoEn)}',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _downloadReport(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: verdeP.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.download, color: verdeP, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  void _downloadReport(BuildContext context) async {
    // Simulación de descarga
    // En un caso real, usar url_launcher para abrir el link o dio para descargar
    // final url = Uri.parse(reporte.s3Url);
    // if (await canLaunchUrl(url)) {
    //   await launchUrl(url);
    // }

    // Mostrar notificación personalizada
    _mostrarNotificacion(
      context,
      'Descarga iniciada',
      'El reporte ${reporte.tipoReporte} se está descargando.',
    );

    // Simular completado
    await Future.delayed(const Duration(seconds: 2));
    if (context.mounted) {
      _mostrarNotificacion(
        context,
        'Descarga completada',
        'El reporte se ha guardado en descargas.',
      );
    }
  }

  void _mostrarNotificacion(BuildContext context, String title, String body) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 10, right: 16, left: 16),
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(seconds: 4),
        content: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4.0, right: 8.0),
                child: Icon(Icons.file_download_done, color: verdeP, size: 24),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color.fromRGBO(50, 50, 50, 1),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      body,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color.fromRGBO(100, 100, 100, 1),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
