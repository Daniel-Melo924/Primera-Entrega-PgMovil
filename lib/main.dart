import 'package:flutter/material.dart';
import 'package:mi_primer_app/features/reportes/data/reportes_locales.dart';
import 'package:mi_primer_app/features/reportes/domain/reporte.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reportes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const PantallaReportes(),
    );
  }
}

class PantallaReportes extends StatefulWidget {
  const PantallaReportes({super.key});

  @override
  State<PantallaReportes> createState() => _PantallaReportesState();
}

class _PantallaReportesState extends State<PantallaReportes> {
  late final Future<List<Reporte>> _reportes = ReportesLocales().obtenerTodos();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reportes')),
      body: FutureBuilder<List<Reporte>>(
        future: _reportes,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'No se pudieron cargar los reportes.\n\n'
                  '${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final reportes = snapshot.data ?? const <Reporte>[];

          if (reportes.isEmpty) {
            return const Center(child: Text('No hay reportes disponibles.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: reportes.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final reporte = reportes[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Icon(
                    reporte.tieneEvidencia
                        ? Icons.photo_outlined
                        : Icons.description_outlined,
                  ),
                ),
                title: Text(
                  reporte.titulo,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '${reporte.ubicacion.barrio} · '
                    '${reporte.estado.etiqueta}',
                  ),
                ),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }
}
