import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:softgreen/providers/user_provider.dart';
import 'package:softgreen/services/auth_service.dart';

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
          icon: const Icon(
            Icons.close,
            size: 30,
            color: Color.fromRGBO(64, 64, 64, 1),
          ),
          onPressed: () {},
        ),
        title: Text(
          'Configuración',
          style: GoogleFonts.manrope(
            textStyle: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color.fromRGBO(64, 64, 64, 1),
            ),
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
                color: const Color.fromRGBO(233, 231, 234, 1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color.fromRGBO(87, 138, 110, 1),
                    child: Icon(Icons.person, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Consumer<UserProvider>(
                          builder: (context, provider, child) {
                            return Text(
                              provider.user?.nombre ?? 'Usuario',
                              style: GoogleFonts.manrope(
                                textStyle: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromRGBO(64, 64, 64, 1),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Administrador',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              color: Color.fromRGBO(165, 165, 171, 1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: const Icon(
                      Icons.edit,
                      size: 28,
                      color: Color.fromRGBO(87, 138, 110, 1),
                    ),
                    onPressed: () {
                      context.go('/Pantalla_editar');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // DETALLES
            Text(
              "Detalles",
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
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
            Text(
              "Perfil",
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),

            const SizedBox(height: 12),

            _buildOption(
              icon: Icons.person_outline,
              title: "Reportes",
              onTap: () {
                context.go('/reportes');
              },
              iconColor: Colors.green,
            ),

            const SizedBox(height: 28),

            // NOTIFICACIONES
            Text(
              "Notificaciones",
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),

            const SizedBox(height: 12),

            _buildSwitchItem(
              icon: Icons.notifications_active_outlined,
              title: "Notificaciones",
              value: notifON,
              onChanged: (v) => setState(() => notifON = v),
              iconColor: const Color.fromRGBO(87, 138, 110, 1),
            ),

            const SizedBox(height: 28),

            // GENERAL
            Text(
              "General",
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),

            const SizedBox(height: 12),

            _buildOption(
              icon: Icons.description_outlined,
              title: "Términos y Condiciones",
              onTap: () {},
              iconColor: const Color.fromRGBO(87, 138, 110, 1),
            ),

            const SizedBox(height: 14),

            _buildOption(
              icon: Icons.help_outline,
              title: "FAQs",
              onTap: () {},
              iconColor: const Color.fromRGBO(87, 138, 110, 1),
            ),

            const SizedBox(height: 45),

            // CERRAR SESIÓN
            Center(
              child: InkWell(
                onTap: () async {
                  // Mostrar diálogo de confirmación
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        title: Text(
                          '¿Cerrar sesión?',
                          style: GoogleFonts.manrope(
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color.fromRGBO(64, 64, 64, 1),
                            ),
                          ),
                        ),
                        content: Text(
                          'Se eliminará tu token de acceso y tendrás que volver a iniciar sesión.',
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                              color: Color.fromRGBO(165, 165, 171, 1),
                            ),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Cancelar',
                              style: GoogleFonts.inter(
                                textStyle: const TextStyle(
                                  color: Color.fromRGBO(165, 165, 171, 1),
                                ),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromRGBO(
                                87,
                                138,
                                110,
                                1,
                              ),
                            ),
                            onPressed: () async {
                              // Eliminar token
                              await AuthService().logout();

                              // Navegar a login y limpiar stack
                              if (context.mounted) {
                                context.go('/login');
                              }
                            },
                            child: Text(
                              'Cerrar sesión',
                              style: GoogleFonts.manrope(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    "Cerrar sesión",
                    style: GoogleFonts.manrope(
                      textStyle: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(87, 138, 110, 1),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            Center(
              child: Text(
                "versión 1.0",
                style: GoogleFonts.inter(
                  textStyle: const TextStyle(
                    color: Color.fromRGBO(165, 165, 171, 1),
                  ),
                ),
              ),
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
    Color iconColor = const Color.fromRGBO(64, 64, 64, 1),
  }) {
    return Row(
      children: [
        Icon(icon, size: 30, color: iconColor),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.manrope(
              textStyle: const TextStyle(
                fontSize: 18,
                color: Color.fromRGBO(64, 64, 64, 1),
              ),
            ),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color.fromRGBO(87, 138, 110, 1),
        ),
      ],
    );
  }

  // OPTION ITEM

  Widget _buildOption({
    required IconData icon,
    required String title,
    required Function() onTap,
    Color iconColor = const Color.fromRGBO(64, 64, 64, 1),
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 30, color: iconColor),
          const SizedBox(width: 12),
          Text(
            title,
            style: GoogleFonts.manrope(
              textStyle: const TextStyle(
                fontSize: 18,
                color: Color.fromRGBO(64, 64, 64, 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
