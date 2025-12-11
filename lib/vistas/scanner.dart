import 'dart:developer' as console;

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  bool isScanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty && !isScanned) {
                final String code = barcodes.first.rawValue ?? '---';
                final RegExp regExp = RegExp(r'id:([a-zA-Z0-9]+)');
                final match = regExp.firstMatch(code);
                if (match != null && match.group(1) != null) {
                  final String idValue = match.group(1)!;
                  console.log('ID extraído: $idValue');
                  _showBottomPanel(context, idValue);
                }
                
              }
            },
          ),

          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(82, 255, 255, 255),
              ),
              child: const Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'Enfoca el código en este marco',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showBottomPanel(BuildContext context, String idValue) {
    showModalBottomSheet(
      context: context,
      // 🚫 No necesitas isScrollControlled: true si solo quieres la altura del contenido
      builder: (BuildContext context) {
        return Container(
          // Opcional: para darle forma y color
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Padding(
                // Aplicamos Padding horizontal de 20.0
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Text(
                  'Dispositivo Encontrado',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              // Espacio (SizedBox) debajo del título para separarlo
              const SizedBox(height: 15.0),

              // 2. Detalles (Nombre, ID, Imagen) dentro de un Padding y un Row
              Padding(
                // Aplicamos Padding horizontal de 20.0
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  // Alinea los elementos al inicio y al final de la fila
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment
                      .start, // Alinea el texto a la parte superior
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          // Nombre
                          Text(
                            'Nombre: pack arduino uno',
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 5.0),
                          // ID
                          Text(
                            'ID: $idValue',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        8.0,
                      ), // Bordes redondeados opcionales
                      child: Image.asset(
                        'assets/arduino_image.png', // <--- Reemplaza con tu ruta
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Muestra un ícono si la imagen no se carga
                          return const Icon(Icons.usb_rounded, size: 60);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Espacio (SizedBox) antes del botón
              const SizedBox(height: 30.0),

              // 4. Botón "Vincular" con Padding Lateral de 20.0
              Padding(
                // Aplicamos Padding horizontal de 20.0
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: ElevatedButton(
                  // El botón no ocupará todo el ancho si no se usa un Container/SizedBox con un ancho definido.
                  // Por defecto, ElevatedButton se ajusta al ancho de su padre (Padding en este caso).
                  onPressed: () {
                    // Lógica para vincular el dispositivo
                    Navigator.pop(
                      context,
                    ); // Cierra el modal después de la acción
                  },
                  style: ElevatedButton.styleFrom(
                    // Opcional: Para darle el ancho máximo permitido por el Padding
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Vincular', style: TextStyle(fontSize: 18)),
                ),
              ),

              // Opcional: Un poco de padding en la parte inferior para el 'bottom safe area'
              const SizedBox(height: 20.0),
            ],
          ),
        );
      },
    );
  }
}
