import 'package:flutter/material.dart';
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

class _Pantalla_reportesState extends State<Pantalla_reportes> {
  late ReportService _reportService;
  List<ReporteDto> _reportes = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _reportService = ReportService();
    
  }

  void _showReportModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _ReportOptionsModal(
        onGenerarReporte: () => _navigateToGenerarReporte(context),
        onUltimosReportes: () => _loadReportes(),
      ),
    );
  }

  void _navigateToGenerarReporte(BuildContext context) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GenerarReporteScreen()),
    );
  }

  Future<void> _loadReportes() async {
    setState(() => _isLoading = true);
    try {
      final reportes = await _reportService.obtenerMisReportes();
      setState(() {
        _reportes = reportes;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Informes',
          style: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: negro,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: negro),
      ),
      body: _reportes.isEmpty && !_isLoading
          ? _buildEmptyState()
          : _isLoading
              ? const Center(child: CircularProgressIndicator(color: verdeP))
              : _buildReportesList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.description_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'No hay reportes generados',
            style: GoogleFonts.inter(
              fontSize: 16,
              color: gris,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _showReportModal,
            icon: const Icon(Icons.add),
            label: Text(
              'Generar Reporte',
              style: GoogleFonts.manrope(fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: verdeP,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportesList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: _reportes.map((reporte) {
        return _ReporteCard(reporte: reporte);
      }).toList(),
    );
  }
}

class _ReportOptionsModal extends StatelessWidget {
  final VoidCallback onGenerarReporte;
  final VoidCallback onUltimosReportes;

  const _ReportOptionsModal({
    required this.onGenerarReporte,
    required this.onUltimosReportes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Informes',
            style: GoogleFonts.manrope(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: negro,
            ),
          ),
          const SizedBox(height: 32),
          // Opción 1: Generar Informe
          _buildOptionCard(
            icon: Icons.add_circle_outline,
            title: 'Generar informe',
            subtitle: 'Crear así...',
            onTap: () {
              onGenerarReporte();
            },
          ),
          const SizedBox(height: 16),
          // Línea divisoria
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          // Opción 2: Últimos Informes
          _buildOptionCard(
            icon: Icons.history,
            title: 'Últimos informes',
            subtitle: 'Mira tus reportes...',
            onTap: () {
              Navigator.pop(context);
              onUltimosReportes();
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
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
  final Map<int, String> _sectores = {
    1: 'Tomate'
  };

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
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: verdeP),
          ),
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
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: verdeP),
          ),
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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reporte generado exitosamente'),
            backgroundColor: verdeP,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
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
        iconTheme: const IconThemeData(color: negro),
      ),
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
        hint: Text(
          hint,
          style: GoogleFonts.inter(color: Colors.grey[400]),
        ),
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

  Widget _buildDateField({
    required String label,
    required VoidCallback onTap,
  }) {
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
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: gris,
                  ),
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

  void _downloadReport(BuildContext context) {
    // Aquí implementar descarga del PDF usando el reporte.s3Url
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Descargando: ${reporte.tipoReporte}'),
        backgroundColor: verdeP,
      ),
    );
    // Usar package: http para descargar
    // Usar package: path_provider para guardar en el dispositivo
  }
}
