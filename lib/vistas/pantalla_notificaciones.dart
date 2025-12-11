import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:softgreen/models/response/NotificacionResponse.dart';
import 'package:softgreen/services/NotificacionService.dart';
import 'package:softgreen/services/NotificationManager.dart';

class Pantalla_notificaciones extends StatelessWidget {
  const Pantalla_notificaciones({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notificaciones App',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.white,
        primaryColor: const Color.fromRGBO(87, 138, 110, 1),
        colorScheme: ColorScheme.light(
          primary: const Color.fromRGBO(87, 138, 110, 1),
          secondary: const Color.fromRGBO(64, 64, 64, 1),
          surface: Colors.white,
        ),
      ),
      home: const NotificationsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificacionService _service = NotificacionService();
  final NotificationManager _notificationManager = NotificationManager();
  List<NotificacionResponse> hoy = [];
  List<NotificacionResponse> ayer = [];

  @override
  void initState() {
    super.initState();
    cargarNotificaciones();
    // Escuchar cambios en las notificaciones
    _notificationManager.addListener(_onNewNotification);
  }

  @override
  void dispose() {
    _notificationManager.removeListener(_onNewNotification);
    super.dispose();
  }

  void _onNewNotification() {
    cargarNotificaciones();
  }

  Future<void> cargarNotificaciones() async {
    try {
      final data = await _service.fetchNotificaciones();

      final now = DateTime.now();

      setState(() {
        hoy = data.where((n) =>
            n.fechaCreacion.day == now.day &&
            n.fechaCreacion.month == now.month &&
            n.fechaCreacion.year == now.year).toList();

        final ayerDate = now.subtract(const Duration(days: 1));
        ayer = data.where((n) =>
            n.fechaCreacion.day == ayerDate.day &&
            n.fechaCreacion.month == ayerDate.month &&
            n.fechaCreacion.year == ayerDate.year).toList();
      });
    } catch (e) {
      print('Error cargando notificaciones: $e');
    }
  }

  String _getFormattedDate() {
    final now = DateTime.now();

    const days = [
      "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado", "Domingo",
    ];

    const months = [
      "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
      "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre",
    ];

    return "${days[now.weekday - 1]} ${now.day}, ${months[now.month - 1]}";
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);

    if (diff.inMinutes < 60) return "Hace ${diff.inMinutes} minutos";
    if (diff.inHours < 24) return "Hace ${diff.inHours} horas";

    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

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
                  _getFormattedDate(),
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(154, 155, 161, 1),
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  'Notificaciones',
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
                  child: Icon(Icons.outbox, color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),

      body: RefreshIndicator(
        onRefresh: cargarNotificaciones,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TodayNotificationsSection(
                notificaciones: hoy,
                timeAgoFn: _timeAgo,
              ),

              if (ayer.isNotEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Divider(color: Color(0xFFE0E0E0), height: 1),
                ),

              if (ayer.isNotEmpty)
                YesterdayNotificationsSection(
                  notificaciones: ayer,
                  timeAgoFn: _timeAgo,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class TodayNotificationsSection extends StatelessWidget {
  final List<NotificacionResponse> notificaciones;
  final String Function(DateTime) timeAgoFn;

  const TodayNotificationsSection({
    super.key,
    required this.notificaciones,
    required this.timeAgoFn,
  });

  @override
  Widget build(BuildContext context) {
    if (notificaciones.isEmpty) {
      return const SizedBox();
    }

    return Column(
      children: notificaciones.map((n) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: NotificationItem(
            title: n.titulo,
            description: n.contenido,
            timeAgo: timeAgoFn(n.fechaCreacion),
          ),
        );
      }).toList(),
    );
  }
}

class YesterdayNotificationsSection extends StatelessWidget {
  final List<NotificacionResponse> notificaciones;
  final String Function(DateTime) timeAgoFn;

  const YesterdayNotificationsSection({
    super.key,
    required this.notificaciones,
    required this.timeAgoFn,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ayer',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),

        ...notificaciones.map((n) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: NotificationItem(
              title: n.titulo,
              description: n.contenido,
              timeAgo: timeAgoFn(n.fechaCreacion),
            ),
          );
        }).toList(),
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
      height: 104,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(233, 231, 234, 1),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(9),
      child: Row(
        children: [
          Container(
            width: 49,
            height: 49,
            decoration: const BoxDecoration(
              color: Color.fromRGBO(196, 208, 203, 1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.notifications, color: Colors.white, size: 24),
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(64, 64, 64, 1),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    textStyle: const TextStyle(
                      color: Color.fromRGBO(154, 155, 161, 1),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(87, 138, 110, 1),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeAgo,
                      style: GoogleFonts.inter(
                        textStyle: const TextStyle(
                          color: Color.fromRGBO(87, 138, 110, 1),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
