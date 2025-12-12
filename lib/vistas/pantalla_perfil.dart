import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:softgreen/models/response/PerfilUpdate.dart';
import 'package:softgreen/providers/user_provider.dart';

class Pantalla_perfil extends StatefulWidget {
  const Pantalla_perfil({super.key});

  @override
  State<Pantalla_perfil> createState() => _Pantalla_perfilState();
}

class _Pantalla_perfilState extends State<Pantalla_perfil> {
  // Controladores para edición
  late TextEditingController _nombreController;
  late TextEditingController _telefonoController;
  late TextEditingController _correoController;

  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().user;
    _nombreController = TextEditingController(text: user?.nombre ?? '');
    _telefonoController = TextEditingController(
      text: user?.telefono.toString() ?? '',
    );
    _correoController = TextEditingController(text: user?.correoOpcional ?? '');

    _nombreController.addListener(_checkForChanges);
    _telefonoController.addListener(_checkForChanges);
    _correoController.addListener(_checkForChanges);
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _telefonoController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  void _checkForChanges() {
    final user = context.read<UserProvider>().user;
    if (user == null) return;

    final nombreChanged = _nombreController.text != user.nombre;
    final telefonoChanged =
        _telefonoController.text != user.telefono.toString();
    final correoChanged = _correoController.text != user.correoOpcional;

    setState(() {
      _hasChanges = nombreChanged || telefonoChanged || correoChanged;
    });
  }

  Future<void> _guardarCambios() async {
    final provider = context.read<UserProvider>();
    final user = provider.user;
    if (user == null) return;

    final nuevoNombre = _nombreController.text;
    final nuevoTelefono =
        int.tryParse(_telefonoController.text) ?? user.telefono;
    final nuevoCorreo = _correoController.text;

    final update = PerfilUpdate(
      nombre: nuevoNombre,
      telefono: nuevoTelefono,
      correoOpcional: nuevoCorreo,
    );

    final success = await provider.updateProfile(update);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Perfil actualizado correctamente")),
      );
      setState(() {
        _hasChanges = false;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error al actualizar el perfil")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final altoPantalla = MediaQuery.of(context).size.height;

    return Consumer<UserProvider>(
      builder: (context, provider, child) {
        final perfil = provider.user;

        if (provider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (perfil == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("No se pudo cargar el perfil"),
                  ElevatedButton(
                    onPressed: () => provider.fetchProfile(),
                    child: const Text("Reintentar"),
                  ),
                ],
              ),
            ),
          );
        }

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
                      child: Image.asset(
                        'assets/perfil.jpg',
                        fit: BoxFit.cover,
                      ),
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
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

                      _buildEditableField(
                        controller: _nombreController,
                        label: "Nombre",
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 15),

                      _buildEditableField(
                        controller: _telefonoController,
                        label: "Teléfono",
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 15),

                      _buildEditableField(
                        controller: _correoController,
                        label: "Correo Electrónico",
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 25),

                      if (_hasChanges)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromRGBO(
                                87,
                                138,
                                110,
                                1,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.save, color: Colors.white),
                            label: Text(
                              "Actualizar Perfil",
                              style: GoogleFonts.manrope(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            onPressed: _guardarCambios,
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

  Widget _buildEditableField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(233, 231, 234, 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromRGBO(87, 138, 110, 1)),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                labelText: label,
                labelStyle: GoogleFonts.inter(
                  textStyle: const TextStyle(
                    fontSize: 13,
                    color: Color.fromRGBO(165, 165, 171, 1),
                  ),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
              style: GoogleFonts.manrope(
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(64, 64, 64, 1),
                ),
              ),
            ),
          ),
          const Icon(
            Icons.edit,
            size: 18,
            color: Color.fromRGBO(87, 138, 110, 1),
          ),
        ],
      ),
    );
  }
}
