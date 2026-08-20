import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/domain/estado_reporte.dart';
import 'package:mi_primer_app/features/reportes/domain/reporte.dart';
import 'package:mi_primer_app/features/reportes/domain/ubicacion.dart';

void main() {
  group('serialización', () {
    test('un reporte sobrevive la ida y vuelta a JSON sin perder nada', () {
      final original = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const ['https://ejemplo.co/f/1.jpg'],
      );

      final texto = jsonEncode(original.toJson());

      final vuelta = Reporte.fromJson(
        jsonDecode(texto) as Map<String, dynamic>,
      );

      expect(vuelta, equals(original));
    });

    test('un reporte sin la clave fotos se lee con la lista vacía', () {
      final json = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      ).toJson();

      json.remove('fotos');

      expect(Reporte.fromJson(json).fotos, isEmpty);
    });

    test('un reporte sin título informa qué campo falló', () {
      final json = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      ).toJson();

      json.remove('titulo');

      expect(() => Reporte.fromJson(json), throwsA(isA<CampoInvalido>()));
    });

    test('una fecha que no es ISO 8601 se rechaza', () {
      final json = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      ).toJson();

      json['creadoEn'] = '10 de agosto';

      expect(() => Reporte.fromJson(json), throwsA(isA<CampoInvalido>()));
    });

    test('la hora se conserva en UTC sin cambiarse cinco horas', () {
      final reporte = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      final json = reporte.toJson();

      expect(json['creadoEn'], '2026-08-10T19:05:00.000Z');
    });
  });

  group('igualdad y copia', () {
    test('dos reportes con los mismos datos son iguales', () {
      final reporte1 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      final reporte2 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      expect(reporte1, equals(reporte2));
    });

    test('dos reportes con los mismos datos comparten hashCode', () {
      final reporte1 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      final reporte2 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      expect(reporte1.hashCode, equals(reporte2.hashCode));
    });

    test('dos reportes con fotos distintas no son iguales', () {
      final reporte1 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const ['foto1.jpg'],
      );

      final reporte2 = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const ['foto2.jpg'],
      );

      expect(reporte1, isNot(equals(reporte2)));
    });

    test('copyWith cambia solo el título que se le pasa', () {
      final original = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      final copia = original.copyWith(titulo: 'Otro título');

      expect(copia.titulo, 'Otro título');
      expect(copia.id, original.id);
      expect(copia.descripcion, original.descripcion);
      expect(copia.creadoEn, original.creadoEn);
    });
  });

  group('reglas de negocio', () {
    test('un reporte en revisión no se puede editar', () {
      final reporte = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const EnRevision('cuadrilla-3'),
        fotos: const [],
      );

      expect(reporte.sePuedeEditar, isFalse);
    });

    test('un reporte rechazado sí se puede editar', () {
      final reporte = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Rechazado('faltan fotos'),
        fotos: const [],
      );

      expect(reporte.sePuedeEditar, isTrue);
    });

    test('un reporte de hace 40 días está vencido', () {
      final reporte = Reporte(
        id: 'rep-001',
        titulo: 'Hueco en la carrera 19',
        descripcion: 'Medio metro frente al bloque C.',
        ubicacion: const Ubicacion(
          latitud: 10.4631,
          longitud: -73.2532,
          barrio: 'Centro',
        ),
        creadoEn: DateTime.utc(2026, 8, 10, 19, 5),
        estado: const Borrador(),
        fotos: const [],
      );

      final ahora = DateTime.utc(2026, 9, 20);

      expect(reporte.estaVencido(ahora), isTrue);
    });
  });
}
