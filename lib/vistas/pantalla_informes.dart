import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Pantalla_informes extends StatelessWidget {
  const Pantalla_informes({super.key});

  @override
  Widget build(BuildContext context) {
    final informes = List.generate(9, (i) => '00/00/000${i + 1}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Informes',
          style: GoogleFonts.manrope(
            textStyle: const TextStyle(
              color: Color.fromRGBO(64, 64, 64, 1),
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Color.fromRGBO(64, 64, 64, 1)),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            // BUSCADOR
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar Informe 00/00/0000',
                hintStyle: GoogleFonts.inter(
                  textStyle: const TextStyle(
                    color: Color.fromRGBO(165, 165, 171, 1),
                  ),
                ),
                prefixIcon: const Icon(Icons.search, color: Color.fromRGBO(165, 165, 171, 1)),
                filled: true,
                fillColor: const Color.fromRGBO(233, 231, 234, 1),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: informes.length,
                itemBuilder: (context, index) {
                  final fecha = informes[index];
                  return InformeCard(
                    numero: index + 1,
                    fecha: fecha,
                    onTap: () {
                      context.go('/informes');
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InformeCard extends StatelessWidget {
  final int numero;
  final String fecha;
  final VoidCallback onTap;

  const InformeCard({super.key, 
    required this.numero,
    required this.fecha,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

        // CÍRCULO VERDE AQUÍ ✔️
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: numero % 2 == 0
              ? const Color.fromRGBO(87, 138, 110, 1) // verde primario
              : const Color.fromRGBO(196, 208, 203, 1), // verde suave
          child: Text(
            '$numero',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        title: Text(
          'Informe disponible $fecha',
          style: GoogleFonts.manrope(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(64, 64, 64, 1),
            ),
          ),
        ),

        trailing: const Icon(Icons.keyboard_arrow_down, size: 28, color: Color.fromRGBO(165, 165, 171, 1)),
        onTap: onTap,
      ),
    );
  }
}
