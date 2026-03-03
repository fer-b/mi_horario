import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Clase {
  final String materia;
  final String dia;
  final String horaInicio;
  final String horaFin;
  final String aula;
  final Color color;

  Clase({
    required this.materia,
    required this.dia,
    required this.horaInicio,
    required this.horaFin,
    required this.aula,
    required this.color,
  });
}

final List<Clase> horario = [
  Clase(
    materia: "Inteligencia Artificial",
    dia: "Lunes",
    horaInicio: "14:00",
    horaFin: "16:00",
    aula: "G1",
    color: Colors.deepPurple,
  ),
  Clase(
    materia: "Administración de Redes",
    dia: "Lunes",
    horaInicio: "16:00",
    horaFin: "18:00",
    aula: "H2",
    color: Colors.blue,
  ),
  Clase(
    materia: "Taller de Investigación 1",
    dia: "Martes",
    horaInicio: "10:00",
    horaFin: "12:00",
    aula: "H12",
    color: Colors.orange,
  ),
  Clase(
    materia: "Programación de Aplicaciones Móviles",
    dia: "Martes",
    horaInicio: "14:00",
    horaFin: "17:00",
    aula: "H2",
    color: Colors.green,
  ),
  Clase(
    materia: "Desarrollo Backend",
    dia: "Miércoles",
    horaInicio: "09:00",
    horaFin: "11:00",
    aula: "H8",
    color: Colors.red,
  ),
  Clase(
    materia: "Inteligencia Artificial",
    dia: "Miércoles",
    horaInicio: "11:00",
    horaFin: "13:00",
    aula: "H12",
    color: Colors.deepPurple,
  ),
  Clase(
    materia: "Gestión Ágil de Proyectos de Software",
    dia: "Miércoles",
    horaInicio: "13:00",
    horaFin: "16:00",
    aula: "H11",
    color: Colors.teal,
  ),
  Clase(
    materia: "Taller de Investigación 1",
    dia: "Jueves",
    horaInicio: "11:00",
    horaFin: "13:00",
    aula: "LCOM4",
    color: Colors.orange,
  ),
  Clase(
    materia: "Programación de Aplicaciones Móviles",
    dia: "Jueves",
    horaInicio: "14:00",
    horaFin: "16:00",
    aula: "H8",
    color: Colors.green,
  ),
  Clase(
    materia: "Desarrollo Backend",
    dia: "Viernes",
    horaInicio: "10:00",
    horaFin: "13:00",
    aula: "H10",
    color: Colors.red,
  ),
  Clase(
    materia: "Gestión Ágil de Proyectos de Software",
    dia: "Viernes",
    horaInicio: "13:00",
    horaFin: "15:00",
    aula: "H11",
    color: Colors.teal,
  ),
  Clase(
    materia: "Administración de Redes",
    dia: "Viernes",
    horaInicio: "15:00",
    horaFin: "17:00",
    aula: "H2",
    color: Colors.blue,
  ),
];

Clase? obtenerClaseActual() {
  final ahora = DateTime.now();

  final diasSemana = {
    1: "Lunes",
    2: "Martes",
    3: "Miércoles",
    4: "Jueves",
    5: "Viernes",
  };

  final diaActual = diasSemana[ahora.weekday];
  if (diaActual == null) return null;

  for (var clase in horario.where((c) => c.dia == diaActual)) {
    final inicio = convertirAHora(clase.horaInicio, ahora);
    final fin = convertirAHora(clase.horaFin, ahora);

    if (ahora.isAfter(inicio) && ahora.isBefore(fin)) {
      return clase;
    }
  }

  return null;
}

DateTime convertirAHora(String hora, DateTime referencia) {
  final partes = hora.split(":");
  return DateTime(
    referencia.year,
    referencia.month,
    referencia.day,
    int.parse(partes[0]),
    int.parse(partes[1]),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HorarioScreen(),
    );
  }
}

class HorarioScreen extends StatefulWidget {
  const HorarioScreen({super.key});

  @override
  State<HorarioScreen> createState() => _HorarioScreenState();
}

class _HorarioScreenState extends State<HorarioScreen> {
  @override
  Widget build(BuildContext context) {
    final claseActual = obtenerClaseActual();

    return Scaffold(
      appBar: AppBar(title: const Text("Mi Horario Escolar")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: claseActual?.color ?? Colors.grey.shade300,
            child: claseActual != null
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Ahora tienes:",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        claseActual.materia,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "${claseActual.horaInicio} - ${claseActual.horaFin} | Aula ${claseActual.aula}",
                      ),
                    ],
                  )
                : const Text(
                    "No tienes clase ahora 🎉",
                    style: TextStyle(fontSize: 18),
                  ),
          ),
          Expanded(
            child: ListView(
              children: _buildHorarioPorDia(),
            ),
          )
        ],
      ),
    );
  }

  List<Widget> _buildHorarioPorDia() {
    final dias = ["Lunes", "Martes", "Miércoles", "Jueves", "Viernes"];

    return dias.map((dia) {
      final clasesDelDia =
          horario.where((clase) => clase.dia == dia).toList();

      return ExpansionTile(
        title: Text(
          dia,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        children: clasesDelDia.map((clase) {
          return Card(
            color: clase.color.withValues(alpha: 0.15),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(
                clase.materia,
                style: TextStyle(color: clase.color),
              ),
              subtitle: Text(
                  "${clase.horaInicio} - ${clase.horaFin}\nAula: ${clase.aula}"),
            ),
          );
        }).toList(),
      );
    }).toList();
  }
}