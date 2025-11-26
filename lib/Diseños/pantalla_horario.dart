import 'package:flutter/material.dart';

class Pantalla_horario extends StatelessWidget {
  const Pantalla_horario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.black54),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(width: 16),
            const Text(
              "Registro Horario",
              style: TextStyle(
                fontSize: 22,
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CALENDARIO ANIMADO COMPLETO
            AnimatedCalendar(),

            // RIEGOS DEL DÍA
            const SizedBox(height: 10),
            const Text(
              "Riegos día",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),

            // 6:00 AM
            _buildHourLabel("6:00 AM"),
            _buildGreenCard(
              titulo: "Riego de la mañana",
              hora: "6:05 AM",
              subtitulo: "Tiempo: XXXX",
            ),
            const SizedBox(height: 20),

            // 10:00 AM
            _buildHourLabel("10:00 AM"),
            _buildGreyCard(
              titulo: "Riego Media Mañana",
              hora: "10:05 AM",
              subtitulo: "Tiempo: XXXX",
            ),
            const SizedBox(height: 20),

            // 4:00 PM
            _buildHourLabel("4:00 PM"),
            _buildGreyCard(
              titulo: "Riego Media Tarde",
              hora: "4:05 PM",
              subtitulo: "Tiempo: XXXX",
            ),
            const SizedBox(height: 40),

            // BOTÓN AGREGAR
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 76, 140, 74),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.add, color: Colors.white, size: 32),
                  onPressed: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET: CALENDARIO ANIMADO COMPLETO
class AnimatedCalendar extends StatefulWidget {
  const AnimatedCalendar({super.key});

  @override
  _AnimatedCalendarState createState() => _AnimatedCalendarState();
}

class _AnimatedCalendarState extends State<AnimatedCalendar> {
  DateTime currentDate = DateTime.now();
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: currentDate.month - 1);
  }

  void changeMonth(int page) {
    setState(() {
      currentDate = DateTime(currentDate.year, page + 1, currentDate.day);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Encabezado del calendario
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                );
              },
            ),
            Text(
              "${_getMonthName(currentDate.month)} ${currentDate.year}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 10),

        // CALENDARIO
        SizedBox(
          height: 260, // altura fija para evitar el error
          child: PageView.builder(
            controller: _pageController,
            itemCount: 12,
            onPageChanged: changeMonth,
            itemBuilder: (context, page) {
              return _buildMonthCalendar(
                year: currentDate.year,
                month: page + 1,
              );
            },
          ),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const meses = [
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
    return meses[month - 1];
  }

  Widget _buildMonthCalendar({required int year, required int month}) {
    final firstDay = DateTime(year, month, 1);
    final lastDay = DateTime(year, month + 1, 0);

    int weekDayOfFirst = firstDay.weekday % 7;
    int totalDays = lastDay.day;

    List<int?> days = List.filled(weekDayOfFirst, null);
    days += List.generate(totalDays, (i) => i + 1);

    while (days.length % 7 != 0) {
      days.add(null);
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Text("Dom"),
            Text("Lun"),
            Text("Mar"),
            Text("Mie"),
            Text("Jue"),
            Text("Vie"),
            Text("Sab"),
          ],
        ),
        const SizedBox(height: 12),
        // Filas del calendario
        Column(
          children: [
            for (int i = 0; i < days.length; i += 7)
              _buildCalendarRow(days.sublist(i, i + 7)),
          ],
        ),
      ],
    );
  }
}

// WIDGETS DE CALENDARIO Y TARJETAS
Widget _buildCalendarRow(List<int?> days) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: days.map((day) {
      if (day == null) {
        return const SizedBox(width: 35, height: 35);
      }
      return Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300),
        ),
        alignment: Alignment.center,
        child: Text(
          day.toString(),
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      );
    }).toList(),
  );
}

Widget _buildHourLabel(String hour) {
  return Text(
    hour,
    style: const TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: Colors.black54,
    ),
  );
}

Widget _buildGreenCard({
  required String titulo,
  required String subtitulo,
  required String hora,
}) {
  return Container(
    margin: const EdgeInsets.only(left: 16, top: 10),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 76, 140, 74),
      borderRadius: BorderRadius.circular(14),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      title: Text(titulo, style: const TextStyle(color: Colors.white)),
      subtitle: Text(subtitulo, style: const TextStyle(color: Colors.white70)),
      trailing: Text(
        hora,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget _buildGreyCard({
  required String titulo,
  required String subtitulo,
  required String hora,
}) {
  return Container(
    margin: const EdgeInsets.only(left: 16, top: 10),
    decoration: BoxDecoration(
      color: const Color(0xFFF2F2F2),
      borderRadius: BorderRadius.circular(14),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      title: Text(titulo, style: const TextStyle(color: Colors.black87)),
      subtitle: Text(subtitulo, style: const TextStyle(color: Colors.black54)),
      trailing: Text(
        hora,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
