import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/data/reportes_locales.dart';

const _json = '''
[
  {
    "id": "rep-001",
    "titulo": "Hueco en la carrera 19 con calle 16",
    "descripcion": "Hueco de medio metro frente a la entrada del bloque C.",
    "ubicacion": {
      "latitud": 10.4631,
      "longitud": -73.2532,
      "barrio": "Centro"
    },
    "creadoEn": "2026-08-10T19:05:00Z",
    "estado": {
      "tipo": "enviado",
      "enviadoEn": "2026-08-10T19:06:30Z"
    },
    "fotos": [
      "https://ejemplo.co/f/1.jpg",
      "https://ejemplo.co/f/2.jpg"
    ]
  }
]
''';

void main() {
  test('lee todos los reportes del archivo', () async {
    final repo = ReportesLocales(lector: (_) async => _json);

    final reportes = await repo.obtenerTodos();

    expect(reportes.length, 1);
    expect(reportes.first.id, 'rep-001');
    expect(reportes.first.titulo, 'Hueco en la carrera 19 con calle 16');
  });

  test('busca un reporte por su id', () async {
    final repo = ReportesLocales(lector: (_) async => _json);

    final reporte = await repo.obtenerPorId('rep-001');

    expect(reporte, isNotNull);
    expect(reporte!.id, 'rep-001');
  });

  test('devuelve null cuando el id no existe', () async {
    final repo = ReportesLocales(lector: (_) async => _json);

    final reporte = await repo.obtenerPorId('no-existe');

    expect(reporte, isNull);
  });

  test('rechaza un archivo cuya raíz no es una lista', () async {
    final repo = ReportesLocales(lector: (_) async => '{"a": 1}');

    expect(repo.obtenerTodos(), throwsA(isA<CampoInvalido>()));
  });

  test('el archivo real de assets contiene los tres reportes', () async {
    TestWidgetsFlutterBinding.ensureInitialized();

    final repo = ReportesLocales(lector: rootBundle.loadString);

    final reportes = await repo.obtenerTodos();

    expect(reportes.length, 3);
    expect(reportes[0].id, 'rep-001');
    expect(reportes[1].id, 'rep-002');
    expect(reportes[2].id, 'rep-003');
  });
}
