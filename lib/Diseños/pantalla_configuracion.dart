import 'package:flutter/material.dart';

class Pantalla_configuracion extends StatelessWidget {
  const Pantalla_configuracion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Configuración',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const ConfigurationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ConfigurationScreen extends StatefulWidget {
  const ConfigurationScreen({super.key});

  @override
  State<ConfigurationScreen> createState() => _ConfigurationScreenState();
}

class _ConfigurationScreenState extends State<ConfigurationScreen> {
  bool darkMode = false;
  bool notifON = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, size: 30),
          onPressed: () {},
        ),
        title: const Text(
          'Configuración',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PERFIL DEL USUARIO
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F2F7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFF4CAF50),
                    child: Icon(Icons.person, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Juan Alberto',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Administrador',
                          style: TextStyle(fontSize: 17, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.edit, size: 28),
                    onPressed: () {
                      Navigator.pushNamed(context, '/Pantalla_editar');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // DETALLES
            const Text(
              "Detalles",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 14),

            _buildSwitchItem(
              icon: Icons.dark_mode,
              title: "Modo Oscuro",
              value: darkMode,
              onChanged: (v) => setState(() => darkMode = v),
            ),

            const SizedBox(height: 24),

            // PERFIL
            const Text(
              "Perfil",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 12),

            _buildOption(
              icon: Icons.person_outline,
              title: "Administrar Empleados",
              onTap: () {},
              iconColor: Colors.green,
            ),

            const SizedBox(height: 28),

            // NOTIFICACIONES
            const Text(
              "Notificaciones",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 12),

            _buildSwitchItem(
              icon: Icons.notifications_active_outlined,
              title: "Notificaciones",
              value: notifON,
              onChanged: (v) => setState(() => notifON = v),
              iconColor: Colors.red,
            ),

            const SizedBox(height: 28),

            // GENERAL
            const Text(
              "General",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 12),

            _buildOption(
              icon: Icons.description_outlined,
              title: "Términos y Condiciones",
              onTap: () {},
              iconColor: Colors.orange,
            ),

            const SizedBox(height: 14),

            _buildOption(
              icon: Icons.help_outline,
              title: "FAQs",
              onTap: () {},
              iconColor: Colors.orange,
            ),

            const SizedBox(height: 45),

            // CERRAR SESIÓN
            Center(
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/sesion');
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    "Cerrar sesión",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            const Center(
              child: Text("versión 1.0", style: TextStyle(color: Colors.grey)),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // SWITCH ITEM

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
    Color iconColor = Colors.black87,
  }) {
    return Row(
      children: [
        Icon(icon, size: 30, color: iconColor),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, color: Colors.black87),
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }

  // OPTION ITEM

  Widget _buildOption({
    required IconData icon,
    required String title,
    required Function() onTap,
    Color iconColor = Colors.black87,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 30, color: iconColor),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 18, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
