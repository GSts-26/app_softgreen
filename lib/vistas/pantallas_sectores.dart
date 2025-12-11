import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/response/sector_response.dart';
import 'package:softgreen/services/SectorService.dart';

class SectorScreen extends StatefulWidget {
  const SectorScreen({super.key});

  @override
  State<SectorScreen> createState() => _SectorScreenState();
}

class _SectorScreenState extends State<SectorScreen> {
  late Future<List<SectorResponse>> futureSectors;

  @override
  void initState() {
    super.initState();
    
    futureSectors = SectorService().fetchSectors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 246, 246),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  'Sectores',
                  style: GoogleFonts.manrope(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(64, 64, 64, 1),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () => context.go("/home"),
              customBorder: const CircleBorder(),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(233, 231, 234, 1),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, top: 16, right: 16),
        child: FutureBuilder<List<SectorResponse>>(
          future: futureSectors,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No hay sectores"));
            }

            final sectores = snapshot.data!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- TÍTULO CANTIDAD ---
                 const SizedBox(height: 36),
                Text(
                  "Sectores (${sectores.length})",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF383838),
                  ),
                ),

                // --- LISTA DE CARDS ---
                Expanded(
                  child: ListView.builder(
                    itemCount: sectores.length,
                    itemBuilder: (context, index) {
                      final sector = sectores[index];

                      return Card(
                        color: Colors.white,
                        elevation: 4,
                        shadowColor: Color(0xFF2596BE).withOpacity(0.2),
                        margin: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 4,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                            onTap: () {
                              context.go(
                                '/sectores/${sector.sectorId}',
                                extra: sector.nombre,
                              );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Ícono decorativo
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.agriculture,
                                    color: Colors.teal,
                                    size: 28,
                                  ),
                                ),

                                const SizedBox(width: 16),

                                // Información del sector
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Nombre del sector
                                      Text(
                                        sector.nombre,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      // Línea decorativa
                                      Container(
                                        width: 60,
                                        height: 3,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(255, 11, 126, 114),
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      // Tipo de cultivo
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.grass,
                                            size: 18,
                                            color: Color.fromARGB(255, 133, 131, 131),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            sector.cultivo,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color: Color.fromARGB(224, 92, 91, 91),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
