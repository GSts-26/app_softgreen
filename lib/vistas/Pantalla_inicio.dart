import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    // 💡 Definición de estilos
    const Color gris = Color.fromRGBO(165, 165, 171, 1);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        // Altura fija para evitar problemas de layout
        height: 75, 
        
        decoration: BoxDecoration(
          color: Colors.white, // El color de fondo del Container
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20), // Esquina superior izquierda
            topRight: Radius.circular(20), // Esquina superior derecha
          ),
          boxShadow: [ // Opcional: Para darle un efecto flotante
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -5), 
            ),
          ],
        ),
        // 2. Colocamos el BottomNavigationBar dentro del Container
        child: ClipRRect(
          // IMPORTANTE: Asegura que el BottomNavigationBar respete el borderRadius
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: navigationShell.currentIndex,
            onTap: _onTap,
            
            // Ajustamos el color de fondo aquí
            backgroundColor: Colors.white, 
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: gris,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            unselectedLabelStyle: const TextStyle(fontSize: 12),
            elevation: 0, // Quitamos la elevación del BNV ya que la tiene el Container

            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
              BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Campos'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Sensores'),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Mas'),
            ],
          ),
        ),
      ),
    );
  }
}