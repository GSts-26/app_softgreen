import 'package:flutter/material.dart';
import 'package:softgreen/Dise%C3%B1os/scanner.dart';

class Pantalla_inicio extends StatelessWidget {
  const Pantalla_inicio({super.key});

  @override
  Widget build(BuildContext context) {
    const verde = Color(0xFF4CAF50);


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Buenos días',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
                SizedBox(height: 3),
                Text(
                  'Juan Alberto',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            IconButton(
              icon: const Icon(
                Icons.notifications,
                color: Colors.black,
                size: 30,
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/notificaciones');
              },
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
                color: const Color.fromARGB(255, 247, 247, 247),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Riegos Programados',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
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
                      label: const Text(
                        'Crear Nuevo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 76, 140, 74),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // SECTORES
            const Text(
              'Sectores',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
            const Text(
              'Funciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color.fromARGB(255, 76, 140, 74),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/sesion');
              break;
            case 1:
              Navigator.pushNamed(context, '/informes');
              break;
            case 2:
              Navigator.pushNamed(context, '/horario');
              break;
            case 3:
              Navigator.pushNamed(context, '/configuracion');
              break;
            case 4:
              Navigator.pushNamed(context, '/perfil');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_drive_file_outlined),
            label: 'Informes',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.add_box,
              size: 32,
              color: Color.fromARGB(255, 76, 140, 74),
            ),
            label: 'Horario',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configuración',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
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
          const Icon(Icons.water_drop, color: Color(0xFF4CAF50)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
          Text(hora, style: const TextStyle(color: Colors.black54)),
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
        borderRadius: BorderRadius.circular(16),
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
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),

          Text("Estado: $estado", style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 2),

          Text("Humedad: $humedad", style: const TextStyle(color: Colors.grey)),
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
      onTap: () => Navigator.pushNamed(context, routeName),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 237, 240, 237),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 28,
              color: const Color.fromARGB(221, 129, 129, 129),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
