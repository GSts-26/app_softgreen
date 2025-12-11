// Descomentar en pantalla_reportes.dart el siguiente código para descargas reales

/*
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart'; // Para abrir archivos

void _downloadReport(BuildContext context) async {
  try {
    // Obtener el directorio de descargas
    final dir = await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
    
    // Nombre del archivo
    final fileName = '${reporte.tipoReporte}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    final filePath = '${dir.path}/$fileName';

    // Iniciar descarga
    await Dio().download(
      reporte.s3Url,
      filePath,
      onReceiveProgress: (received, total) {
        // Mostrar progreso
        print('Descargando: ${(received / total * 100).toStringAsFixed(0)}%');
      },
    );

    // Mostrar notificación de éxito
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Descargado exitosamente',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      fileName,
                      style: const TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          backgroundColor: const Color.fromRGBO(87, 138, 110, 1),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'Abrir',
            textColor: Colors.white,
            onPressed: () async {
              await OpenFile.open(filePath);
            },
          ),
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al descargar: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
*/
