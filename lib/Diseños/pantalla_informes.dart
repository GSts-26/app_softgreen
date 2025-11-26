import 'package:flutter/material.dart';

class Pantalla_informes extends StatelessWidget {
  const Pantalla_informes({super.key});

  @override
  Widget build(BuildContext context) {
    final informes = List.generate(9, (i) => '00/00/000${i + 1}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Informes',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            // BUSCADOR
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar Informe 00/00/0000',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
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
                      Navigator.pushNamed(context, '/informes');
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
        borderRadius: BorderRadius.circular(14),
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
              ? const Color(0xFF43A047) // verde fuerte
              : const Color(0xFF66BB6A), // verde suave
          child: Text(
            '$numero',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),

        title: Text(
          'Informe disponible $fecha',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),

        trailing: const Icon(Icons.keyboard_arrow_down, size: 28),
        onTap: onTap,
      ),
    );
  }
}
