import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/response/PerfilResponse.dart';
import 'package:softgreen/models/response/PerfilUpdate.dart';
import 'package:softgreen/services/auth_service.dart';

class Pantalla_perfil extends StatefulWidget {
  const Pantalla_perfil({super.key});

  @override
  State<Pantalla_perfil> createState() => _Pantalla_perfilState();
}

class _Pantalla_perfilState extends State<Pantalla_perfil> {
  final AuthService authService = AuthService();

  late Future<PerfilResponse> futurePerfil;

  @override
  void initState() {
    super.initState();
    futurePerfil = authService.getProfile();
  }

  // ---------- MODAL PARA EDITAR ----------
  void editarCampo(String titulo, String valorInicial, Function(String) onSave) {
    final controller = TextEditingController(text: valorInicial);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(
            "Editar $titulo",
            style: GoogleFonts.manrope(
              textStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(64, 64, 64, 1),
              ),
            ),
          ),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: titulo,
              labelStyle: GoogleFonts.inter(
                textStyle: const TextStyle(
                  color: Color.fromRGBO(165, 165, 171, 1),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          actions: [
            TextButton(
              child: Text(
                "Cancelar",
                style: GoogleFonts.inter(
                  textStyle: const TextStyle(
                    color: Color.fromRGBO(165, 165, 171, 1),
                  ),
                ),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(87, 138, 110, 1),
              ),
              child: Text(
                "Guardar",
                style: GoogleFonts.manrope(
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              onPressed: () {
                onSave(controller.text);
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  // ----------- WIDGET PRINCIPAL ----------
  @override
  Widget build(BuildContext context) {
    final altoPantalla = MediaQuery.of(context).size.height;

    return FutureBuilder<PerfilResponse>(
      future: futurePerfil,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final perfil = snapshot.data!;

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: altoPantalla * 0.37,
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset('assets/perfil.jpg', fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 20,
                    child: GestureDetector(
                      onTap: () => context.go("/configuracion"),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 5,
                              color: Colors.black.withOpacity(0.2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Color.fromRGBO(64, 64, 64, 1),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          perfil.nombre,
                          style: GoogleFonts.manrope(
                            textStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Administrador",
                          style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // ---- INFORMACIÓN PERSONAL ----
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Información Personal",
                        style: GoogleFonts.manrope(
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromRGBO(64, 64, 64, 1),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      campoInfo(
                        icono: Icons.person_outline,
                        titulo: "Nombre",
                        valor: perfil.nombre,
                        onTap: () => editarCampo("Nombre", perfil.nombre, (nuevo) async {
                          final ok = await authService.updateProfile(
                            PerfilUpdate(
                              nombre: nuevo,
                              telefono: perfil.telefono,
                              correoOpcional: perfil.correoOpcional,
                            ),
                          );
                          if (ok) setState(() => futurePerfil = authService.getProfile());
                        }),
                      ),

                      const SizedBox(height: 15),

                      campoInfo(
                        icono: Icons.phone_outlined,
                        titulo: "Teléfono",
                        valor: perfil.telefono.toString(),
                        onTap: () => editarCampo("Teléfono", perfil.telefono.toString(), (nuevo) async {
                          final ok = await authService.updateProfile(
                            PerfilUpdate(
                              nombre: perfil.nombre,
                              telefono: int.parse(nuevo),
                              correoOpcional: perfil.correoOpcional,
                            ),
                          );
                          if (ok) setState(() => futurePerfil = authService.getProfile());
                        }),
                      ),

                      const SizedBox(height: 15),

                      campoInfo(
                        icono: Icons.mail_outline,
                        titulo: "Correo Electrónico",
                        valor: perfil.correoOpcional,
                        onTap: () => editarCampo("Correo", perfil.correoOpcional, (nuevo) async {
                          final ok = await authService.updateProfile(
                            PerfilUpdate(
                              nombre: perfil.nombre,
                              telefono: perfil.telefono,
                              correoOpcional: nuevo,
                            ),
                          );
                          if (ok) setState(() => futurePerfil = authService.getProfile());
                        }),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromRGBO(87, 138, 110, 1),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.delete_outline, color: Colors.white),
                          label: Text(
                            "Eliminar Cuenta",
                            style: GoogleFonts.manrope(
                              textStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- WIDGET DE INFO + ONTAP PARA EDITAR ----------
  Widget campoInfo({
    required IconData icono,
    required String titulo,
    required String valor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(233, 231, 234, 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icono, color: const Color.fromRGBO(87, 138, 110, 1)),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(
                      fontSize: 13,
                      color: Color.fromRGBO(165, 165, 171, 1),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  valor,
                  style: GoogleFonts.manrope(
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color.fromRGBO(64, 64, 64, 1),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(
              Icons.edit,
              size: 18,
              color: Color.fromRGBO(87, 138, 110, 1),
            ),
          ],
        ),
      ),
    );
  }
}
