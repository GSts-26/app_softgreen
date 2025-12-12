import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:softgreen/providers/user_provider.dart';
import 'package:softgreen/vistas/CreateSectorModal.dart';

class Pantalla_inicios extends StatelessWidget {
  const Pantalla_inicios({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.6,
        shadowColor: const Color.fromARGB(255, 207, 206, 206).withOpacity(0.5),
        automaticallyImplyLeading: false,
        toolbarHeight: 70.0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Sección de bienvenida (Izquierda)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Buenos días,',
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(165, 165, 171, 1),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Consumer<UserProvider>(
                  builder: (context, provider, child) {
                    return Text(
                      provider.user?.nombre ?? 'Usuario',
                      style: GoogleFonts.manrope(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(64, 64, 64, 1),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            // Sección de Íconos (Derecha)
            Row(
              children: [
                // 1. Ícono de Notificación (Campana)
                InkWell(
                  onTap: () {
                    context.go("/notificaciones");
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(233, 231, 234, 1),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.notifications,
                        color: Color.fromRGBO(64, 64, 64, 1),
                        size: 24,
                      ),
                    ),
                  ),
                ),

                // Espaciador entre íconos
                const SizedBox(width: 8),

                // 2. NUEVO Ícono de Más
                InkWell(
                  onTap: () {
                    showCreateSectorModal(context);
                  },
                  child: Container(
                    width: 44, // Mismo tamaño para consistencia
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(
                        233,
                        231,
                        234,
                        1,
                      ), // Mismo color de fondo
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons
                            .more_vert, // Ícono de tres puntos verticales (Más)
                        color: Color.fromRGBO(64, 64, 64, 1),
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        centerTitle: false,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TARJETA DEL CLIMA
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: const DecorationImage(
                  image: AssetImage('assets/montanas_logo.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.black.withOpacity(0.25),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text(
                          '25°C',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.cloud, color: Colors.white, size: 36),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _DatoClima(titulo: 'Humedad', valor: '40%'),
                        _DatoClima(titulo: 'Precipitación', valor: '51ml'),
                        _DatoClima(titulo: 'Viento', valor: '45km/h'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// RIEGOS PROGRAMADOS
            Container(
              padding: const EdgeInsets.all(18),
              margin: const EdgeInsets.only(bottom: 30),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(233, 231, 234, 1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riegos Programados',
                    style: GoogleFonts.manrope(
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(64, 64, 64, 1),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _RiegoCard(
                    titulo: 'Riego Media Mañana',
                    hora: '6:05 AM',
                  ),
                  const _RiegoCard(titulo: 'Riego Tarde', hora: '4:30 PM'),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add, size: 20),
                      label: Text(
                        'Crear Nuevo',
                        style: GoogleFonts.manrope(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(87, 138, 110, 1),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // SECTORES
            Text(
              'Sectores',
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: const [
                Expanded(
                  child: _SectorCard(
                    nombre: 'Sector Uno',
                    estado: 'Normal',
                    humedad: '40%',
                    imagen: 'assets/sector1.jpg',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SectorCard(
                    nombre: 'Sector Dos',
                    estado: 'Normal',
                    humedad: '40%',
                    imagen: 'assets/sector1.jpg',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // FUNCIONES
            Text(
              'Funciones',
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),
            const SizedBox(height: 10),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: const [
                _FunctionTile(
                  icon: Icons.bar_chart,
                  label: 'Informes',
                  routeName: '/informes',
                ),
                _FunctionTile(
                  icon: Icons.schedule,
                  label: 'Horario',
                  routeName: '/horario',
                ),
                _FunctionTile(
                  icon: Icons.report,
                  label: 'Reportes',
                  routeName: '/reportes',
                ),
                _FunctionTile(
                  icon: Icons.group,
                  label: 'Miembros',
                  routeName: '/miembros',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

///   WIDGETS SECUNDARIOS

class _DatoClima extends StatelessWidget {
  final String titulo, valor;
  const _DatoClima({required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          titulo,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 3),
        Text(
          valor,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _RiegoCard extends StatelessWidget {
  final String titulo, hora;
  const _RiegoCard({required this.titulo, required this.hora});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.water_drop, color: Color.fromRGBO(87, 138, 110, 1)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              titulo,
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),
          ),
          Text(
            hora,
            style: GoogleFonts.inter(
              textStyle: const TextStyle(
                color: Color.fromRGBO(165, 165, 171, 1),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectorCard extends StatelessWidget {
  final String nombre, estado, humedad, imagen;

  const _SectorCard({
    required this.nombre,
    required this.estado,
    required this.humedad,
    required this.imagen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 146, 145, 145).withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              imagen,
              width: double.infinity,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),

          Text(
            nombre,
            style: GoogleFonts.manrope(
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(64, 64, 64, 1),
              ),
            ),
          ),
          const SizedBox(height: 4),

          Text(
            "Estado: $estado",
            style: GoogleFonts.inter(
              textStyle: const TextStyle(
                color: Color.fromRGBO(165, 165, 171, 1),
                fontSize: 13,
              ),
            ),
          ),

          const SizedBox(height: 2),

          Text(
            "Humedad: $humedad",
            style: GoogleFonts.inter(
              textStyle: const TextStyle(
                color: Color.fromRGBO(165, 165, 171, 1),
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FunctionTile extends StatelessWidget {
  final IconData icon;
  final String label, routeName;
  const _FunctionTile({
    required this.icon,
    required this.label,
    required this.routeName,
  });

  //Funciones

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(routeName),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromRGBO(233, 231, 234, 1),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: const Color.fromRGBO(87, 138, 110, 1)),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(64, 64, 64, 1),
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
