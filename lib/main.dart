import 'package:flutter/material.dart';

void main() {
  runApp(const CurriculumApp());
}

class CurriculumApp extends StatelessWidget {
  const CurriculumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Curriculum Vitae',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      ),
      home: const CurriculumPage(),
    );
  }
}

class CurriculumPage extends StatelessWidget {
  const CurriculumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 850),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 247, 160, 255),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: const [
                  // Columna Izquierda (Datos, Experiencia, Educación)
                  Expanded(
                    flex: 6,
                    child: LeftColumn(),
                  ),
                  // Línea divisoria
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Color(0xFFE5E7EB),
                  ),
                  // Columna Derecha (Foto, Cursos, Habilidades)
                  Expanded(
                    flex: 4,
                    child: RightColumn(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class LeftColumn extends StatelessWidget {
  const LeftColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nombre principal
          const Text(
            'ATENEA\nGONZÁLEZ',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              height: 1.1,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          // Información de contacto
          const Text(
            'Vasco de Gama #132 A\nateneag387@gmail.com.com\n+52-449-170-08-20',
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: Color(0xFF4B5563),
            ),
          ),
          const SizedBox(height: 28),

          // Sección: Experiencia Laboral
          const _SectionHeader(title: 'EXPERIENCIA LABORAL'),
          const SizedBox(height: 12),
          const _JobItem(
            title: 'Smartsolutions | Marketing y redes',
            period: '2021 — Actualidad',
            tasks: [
              'Gestión de cuentas',
              'Marketing digital',
              'Soporte técnico (sistemas de videovigilancia)',
              'Infraestructura física',
            ],
          ),
          const SizedBox(height: 16),
          const _JobItem(
            title: 'CSA Consultores | Soporte y mantenimiento',
            period: 'Marzo 2026 — Julio 2026',
            tasks: [
              'Soporte técnico a computadoras',
              'Infraestructura física',
              'Mantenimiento a impresoras',
              'Networking básico',
              'Respaldos',
              'Monitoreo de infraestructura tecnológica',
            ],
          ),
          const SizedBox(height: 28),

          // Sección: Formación Educativa
          const _SectionHeader(title: 'FORMACIÓN EDUCATIVA'),
          const SizedBox(height: 12),
          const _EducationItem(
            degree: 'Ingeniería en Sistemas Computacionales',
            details: '2023 — Actualidad · Universidad Autónoma de Aguascalientes',
          ),
          const SizedBox(height: 12),
          const _EducationItem(
            degree: 'Bachillerato',
            details: '2020 — 2023 · Bachillerato de la Universidad Autónoma de Aguascalientes Campus Central',
          ),
          const SizedBox(height: 12),
          const _EducationItem(
            degree: 'Secundaria',
            details: '2017 — 2020 · Colegio de Ciencias y Humanidades',
          ),
        ],
      ),
    );
  }
}

class RightColumn extends StatelessWidget {
  const RightColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Foto de Perfil con filtro en blanco y negro
          AspectRatio(
            aspectRatio: 1 / 1.05,
            child: ColorFiltered(
              colorFilter: const ColorFilter.matrix(<double>[
                0.2126, 0.7152, 0.0722, 0, 0,
                0.2126, 0.7152, 0.0722, 0, 0,
                0.2126, 0.7152, 0.0722, 0, 0,
                0,      0,      0,      1, 0,
              ]),
              child: Image.asset(
                'assets/Foto_curriculum.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: const Color(0xFFE5E7EB),
                  child: const Center(
                    child: Icon(Icons.person, size: 70, color: Colors.black26),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Título de puesto/perfil
          const Text(
            'SOPORTE Y MANTENIMIENTO',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 24),

          // Sección: Cursos
          const _SectionHeader(title: 'CURSOS'),
          const SizedBox(height: 10),
          const _CourseItem(
            tag: 'PRE-CERTIFICACIÓN',
            description: 'Pre-certificación networking CISCO',
          ),
          const _CourseItem(
            tag: 'HIKVISION',
            description: 'Gestión de sistemas de videovigilancia',
          ),
          const _CourseItem(
            tag: 'PANDUIT',
            description: 'Curso básico de cableado estructurado',
          ),
          const _CourseItem(
            tag: 'MENDIX',
            description: 'Mendix Rapid Developer (Desarrollo de aplicaciones web)',
          ),
          const _CourseItem(
            tag: 'ARCSERVE',
            description: 'Assured Security (Unified Data Protection)',
          ),
          const SizedBox(height: 20),

          // Sección: Habilidades
          const _SectionHeader(title: 'HABILIDADES'),
          const SizedBox(height: 8),
          ...[
            'Resolución de problemas',
            'Proactividad',
            'Creatividad',
            'Edición',
            'Versatilidad',
            'Español',
            'Inglés',
          ].map(
            (skill) => Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                skill,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFF374151),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.0,
        color: Color(0xFF111827),
      ),
    );
  }
}

class _JobItem extends StatelessWidget {
  final String title;
  final String period;
  final List<String> tasks;

  const _JobItem({
    required this.title,
    required this.period,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          period,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 6),
        ...tasks.map(
          (task) => Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                Expanded(
                  child: Text(
                    task,
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.3,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _EducationItem extends StatelessWidget {
  final String degree;
  final String details;

  const _EducationItem({required this.degree, required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          degree,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          details,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}

class _CourseItem extends StatelessWidget {
  final String tag;
  final String description;

  const _CourseItem({required this.tag, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF374151),
                  height: 1.3,
                ),
                children: [
                  TextSpan(
                    text: '$tag\n',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}