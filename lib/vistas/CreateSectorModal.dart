import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/request/sector_request.dart';
import 'package:softgreen/services/SectorService.dart'; // Asegúrate de que esta ruta sea correcta

// Colores definidos
const Color verdeP = Color.fromRGBO(87, 138, 110, 1);
const Color negro = Color.fromRGBO(64, 64, 64, 1);

class CreateSectorModal extends StatefulWidget {
  const CreateSectorModal({super.key});

  @override
  State<CreateSectorModal> createState() => _CreateSectorModalState();
}

class _CreateSectorModalState extends State<CreateSectorModal> {
  // Datos de Cultivos (ID: Nombre)
  final Map<int, String> _cultivos = {
    1: 'Tomate',
    2: 'Cilantro',
    3: 'Cafe',
  };

  final TextEditingController _nameController = TextEditingController();
  // Eliminado: final TextEditingController _idCultivoController = TextEditingController();
  final TextEditingController _humedadMinController = TextEditingController();
  final TextEditingController _humedadMaxController = TextEditingController();
  
  // Nuevo estado para guardar el ID del cultivo seleccionado
  int? _selectedCultivoId; 
  ModoUmbrales _selectedModoUmbrales = ModoUmbrales.automatico;
  
  // Instancia del servicio de ejemplo (debe existir en tu proyecto)
  final SectorService _sectorService = SectorService(); 
  bool _isLoading = false;
  String? _errorMessage;

  // Función auxiliar para construir los títulos de los campos
  Widget _buildFieldTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 16.0),
      child: Text(
        title,
        style: GoogleFonts.inter(
          textStyle: TextStyle(
            color: Colors.grey[600], // Gris para el texto de campo
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Función auxiliar para construir los campos de texto
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: verdeP, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      style: GoogleFonts.inter(
        textStyle: const TextStyle(
          color: negro,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _setErrorMessage(String message) {
    setState(() {
      _errorMessage = message;
      _isLoading = false;
    });
  }

  // Lógica de creación del sector
  Future<void> _handleCreateSector() async {
    final name = _nameController.text.trim();
    
    // 1. Validaciones básicas
    if (name.isEmpty) {
      return _setErrorMessage("El nombre del sector no puede estar vacío.");
    }
    // VALIDACIÓN NUEVA: Usamos el ID almacenado en el estado
    if (_selectedCultivoId == null) {
      return _setErrorMessage("Debe seleccionar un Cultivo.");
    }
    final idCultivoInt = _selectedCultivoId!;

    double? humedadMin;
    double? humedadMax;

    // 2. Validaciones condicionales (Modo Manual)
    if (_selectedModoUmbrales == ModoUmbrales.manual) {
      humedadMin = double.tryParse(_humedadMinController.text.trim());
      humedadMax = double.tryParse(_humedadMaxController.text.trim());

      if (humedadMin == null || humedadMax == null) {
        return _setErrorMessage("Ambos umbrales (Mínimo y Máximo) son requeridos en modo Manual.");
      }
      if (humedadMin < 0 || humedadMax > 100 || humedadMin >= humedadMax) {
        return _setErrorMessage("Los umbrales deben ser entre 0-100% y el mínimo debe ser menor al máximo.");
      }
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final sectorRequest = SectorRequest(
        nombre: name,
        idCultivo: idCultivoInt,
        modoUmbrales: _selectedModoUmbrales,
        humedadMinManual: humedadMin,
        humedadMaxManual: humedadMax,
      );
      
      final success = await _sectorService.createSector(sectorRequest);

      if (success) {
        if (mounted) {
          Navigator.of(context).pop(true); 
        }
      } else {
        _setErrorMessage("Fallo al crear el sector. El servidor no respondió con éxito.");
      }
    } catch (e) {
      _setErrorMessage("Error de conexión: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 24,
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24, 
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título: Crear Sector (Manrope - Bold)
            Text(
              'Crear Sector',
              style: GoogleFonts.manrope(
                textStyle: TextStyle(
                  color: negro,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- 1. Nombre del Sector ---
            _buildFieldTitle('Nombre del Sector'),
            _buildTextField(
              controller: _nameController,
              hintText: 'Ingrese nombre del sector',
            ),

            // --- 2. ID Cultivo (COMBOBOX) ---
            _buildFieldTitle('Cultivo'),
            DropdownButtonFormField<int>(
              value: _selectedCultivoId,
              hint: Text(
                'Seleccione un Cultivo',
                style: GoogleFonts.inter(color: Colors.grey[400]),
              ),
              isExpanded: true,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: verdeP, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: _cultivos.entries.map((entry) {
                return DropdownMenuItem<int>(
                  value: entry.key, // El valor que se guarda (el ID)
                  child: Text(
                    entry.value, // Lo que se muestra al usuario (el Nombre)
                    style: GoogleFonts.inter(
                      textStyle: const TextStyle(color: negro, fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                );
              }).toList(),
              onChanged: (int? newValue) {
                setState(() {
                  _selectedCultivoId = newValue;
                  _errorMessage = null; // Limpiar error al cambiar
                });
              },
            ),

            // --- 3. Modo de Umbrales ---
            _buildFieldTitle('Modo de Umbrales'),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<ModoUmbrales>(
                    title: Text('Automático', style: GoogleFonts.inter(color: negro)),
                    value: ModoUmbrales.automatico,
                    groupValue: _selectedModoUmbrales,
                    onChanged: (ModoUmbrales? value) {
                      if (value != null) setState(() => _selectedModoUmbrales = value);
                    },
                    activeColor: verdeP,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: RadioListTile<ModoUmbrales>(
                    title: Text('Manual', style: GoogleFonts.inter(color: negro)),
                    value: ModoUmbrales.manual,
                    groupValue: _selectedModoUmbrales,
                    onChanged: (ModoUmbrales? value) {
                      if (value != null) setState(() => _selectedModoUmbrales = value);
                    },
                    activeColor: verdeP,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),

            // --- 4. Campos Condicionales (Solo si es Manual) ---
            if (_selectedModoUmbrales == ModoUmbrales.manual) ...[
              
              _buildFieldTitle('Humedad Mínima (%)'),
              _buildTextField(
                controller: _humedadMinController,
                hintText: 'Ej. 35.0',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
              ),

              _buildFieldTitle('Humedad Máxima (%)'),
              _buildTextField(
                controller: _humedadMaxController,
                hintText: 'Ej. 85.0',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
              ),
            ],
            
            const SizedBox(height: 24),

            // Mensaje de Error
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  _errorMessage!,
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(color: Colors.red, fontSize: 14),
                  ),
                ),
              ),

            // Botón de Crear (Verde) con Loader
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleCreateSector,
                style: ElevatedButton.styleFrom(
                  backgroundColor: verdeP,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  shadowColor: verdeP.withOpacity(0.4),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    : Text(
                        'Crear Sector',
                        style: GoogleFonts.inter(
                          textStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Función auxiliar para mostrar el modal
void showCreateSectorModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
    ),
    builder: (BuildContext context) {
      return const CreateSectorModal();
    },
  ).then((result) {
    if (result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sector creado exitosamente!', style: GoogleFonts.inter()),
          backgroundColor: verdeP,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  });
}