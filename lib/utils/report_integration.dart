// Extensión de GenerarReporteScreen para cargar sectores dinámicamente
// Agregar esto a lib/vistas/pantalla_reportes.dart en la clase GenerarReporteScreen

/*
import 'package:softgreen/services/SectorService.dart';
import 'package:softgreen/models/response/PantallaSectoresResponse.dart';

class GenerarReporteScreen extends StatefulWidget {
  const GenerarReporteScreen({super.key});

  @override
  State<GenerarReporteScreen> createState() => _GenerarReporteScreenState();
}

class _GenerarReporteScreenState extends State<GenerarReporteScreen> {
  late ReportService _reportService;
  late SectorService _sectorService;
  
  int? _selectedSectorId;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isLoading = false;
  bool _isLoadingSectores = true;

  // Dinámico desde la API
  final Map<int, String> _sectores = {};

  @override
  void initState() {
    super.initState();
    _reportService = ReportService();
    _sectorService = SectorService();
    _loadSectores();
  }

  Future<void> _loadSectores() async {
    try {
      // Obtener todos los sectores del usuario
      final response = await _sectorService.getAllSectors();
      
      setState(() {
        for (var sector in response.data) {
          _sectores[sector.id] = sector.nombre;
        }
        _isLoadingSectores = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar sectores: $e')),
        );
      }
      setState(() => _isLoadingSectores = false);
    }
  }

  // ... resto del código igual
}
*/
