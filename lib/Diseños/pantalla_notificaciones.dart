import 'package:flutter/material.dart';

class Pantalla_notificaciones extends StatelessWidget {
  const Pantalla_notificaciones({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notificaciones App',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        cardColor: const Color(0xFFF8F9FA),
        primaryColor: const Color(0xFF4CAF50),
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF4CAF50),
          secondary: const Color(0xFF388E3C),
          surface: const Color(0xFFF8F9FA),
        ),
      ),

      // Ya NO usa rutas
      home: const NotificationsScreen(),

      debugShowCheckedModeBanner: false,
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getFormattedDate(),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Text(
              'Notificaciones',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),

      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TodayNotificationsSection(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Divider(color: Color(0xFFE0E0E0), height: 1),
            ),
            YesterdayNotificationsSection(),
          ],
        ),
      ),
    );
  }
}

String _getFormattedDate() {
  final now = DateTime.now();

  const days = [
    "Lunes",
    "Martes",
    "Miércoles",
    "Jueves",
    "Viernes",
    "Sábado",
    "Domingo",
  ];

  const months = [
    "Enero",
    "Febrero",
    "Marzo",
    "Abril",
    "Mayo",
    "Junio",
    "Julio",
    "Agosto",
    "Septiembre",
    "Octubre",
    "Noviembre",
    "Diciembre",
  ];

  return "${days[now.weekday - 1]} ${now.day}, ${months[now.month - 1]}";
}

class TodayNotificationsSection extends StatelessWidget {
  const TodayNotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        NotificationItem(
          title: 'Riego Programado Exitoso',
          description: 'Ejecutado a las 9 de la mañana',
          timeAgo: 'Hace 3 minutos',
        ),
        SizedBox(height: 16),
        NotificationItem(
          title: 'Riego Programado Exitoso',
          description: 'Ejecutado a las 9 de la mañana',
          timeAgo: 'Hace 2 Horas',
        ),
      ],
    );
  }
}

class YesterdayNotificationsSection extends StatelessWidget {
  const YesterdayNotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 16.0),
          child: Text(
            'Ayer',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        NotificationItem(
          title: 'Riego Programado Exitoso',
          description: 'Ejecutado a las 9 de la mañana',
          timeAgo: 'Hace 2 Horas',
        ),
        SizedBox(height: 16),
        NotificationItem(
          title: 'Riego Programado Exitoso',
          description: 'Ejecutado a las 9 de la mañana',
          timeAgo: 'Hace 2 Horas',
        ),
      ],
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String title;
  final String description;
  final String timeAgo;

  const NotificationItem({
    super.key,
    required this.title,
    required this.description,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getTimeDotColor(timeAgo),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                timeAgo,
                style: const TextStyle(fontSize: 12, color: Colors.black45),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Color _getTimeDotColor(String timeAgo) {
  if (timeAgo.contains('minutos')) {
    return const Color(0xFF4CAF50);
  } else if (timeAgo.contains('Horas')) {
    return const Color(0xFF8BC34A);
  }
  return const Color(0xFF9E9E9E);
}
