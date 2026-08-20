import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/domain/estado_reporte.dart';
import 'package:mi_primer_app/features/reportes/domain/ubicacion.dart';

part 'reporte.freezed.dart';

@freezed
abstract class Reporte with _$Reporte {
  const factory Reporte({
    required String id,
    required String titulo,
    required String descripcion,
    required Ubicacion ubicacion,
    required DateTime creadoEn,
    required EstadoReporte estado,
    @Default([]) List<String> fotos,
  }) = _Reporte;

  const Reporte._();

  bool get tieneEvidencia => fotos.isNotEmpty;

  bool get sePuedeEditar => estado.sePuedeEditar;

  Duration antiguedad(DateTime ahora) {
    return ahora.difference(creadoEn);
  }

  bool estaVencido(DateTime ahora) {
    return antiguedad(ahora).inDays >= 30;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'ubicacion': {
        'latitud': ubicacion.latitud,
        'longitud': ubicacion.longitud,
        'barrio': ubicacion.barrio,
      },
      'creadoEn': creadoEn.toUtc().toIso8601String(),
      'estado': _estadoToJson(),
      'fotos': fotos,
    };
  }

  Map<String, dynamic> _estadoToJson() {
    if (estado is Borrador) {
      return {'tipo': 'borrador'};
    }

    if (estado is Enviado) {
      final e = estado as Enviado;

      return {
        'tipo': 'enviado',
        'enviadoEn': e.enviadoEn.toUtc().toIso8601String(),
      };
    }

    if (estado is EnRevision) {
      final e = estado as EnRevision;

      return {'tipo': 'en_revision', 'asignadoA': e.asignadoA};
    }

    if (estado is Resuelto) {
      final e = estado as Resuelto;

      return {
        'tipo': 'resuelto',
        'resueltoEn': e.resueltoEn.toUtc().toIso8601String(),
        'evidencia': e.evidencia,
      };
    }

    if (estado is Rechazado) {
      final e = estado as Rechazado;

      return {'tipo': 'rechazado', 'motivo': e.motivo};
    }

    throw StateError('Estado desconocido');
  }

  factory Reporte.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('id')) {
      throw const CampoInvalido('id', 'Falta el campo obligatorio', null);
    }

    if (!json.containsKey('titulo')) {
      throw const CampoInvalido('titulo', 'Falta el campo obligatorio', null);
    }

    if (!json.containsKey('descripcion')) {
      throw const CampoInvalido(
        'descripcion',
        'Falta el campo obligatorio',
        null,
      );
    }

    if (!json.containsKey('ubicacion')) {
      throw const CampoInvalido(
        'ubicacion',
        'Falta el campo obligatorio',
        null,
      );
    }

    if (!json.containsKey('creadoEn')) {
      throw const CampoInvalido('creadoEn', 'Falta el campo obligatorio', null);
    }

    if (!json.containsKey('estado')) {
      throw const CampoInvalido('estado', 'Falta el campo obligatorio', null);
    }

    final ubicacionRaw = json['ubicacion'];

    if (ubicacionRaw is! Map<String, dynamic>) {
      throw CampoInvalido(
        'ubicacion',
        'Debe ser un objeto JSON válido',
        ubicacionRaw,
      );
    }

    final ubicacionJson = ubicacionRaw;

    if (!ubicacionJson.containsKey('latitud')) {
      throw CampoInvalido(
        'ubicacion.latitud',
        'Falta el campo obligatorio',
        null,
      );
    }

    if (!ubicacionJson.containsKey('longitud')) {
      throw CampoInvalido(
        'ubicacion.longitud',
        'Falta el campo obligatorio',
        null,
      );
    }

    if (!ubicacionJson.containsKey('barrio')) {
      throw CampoInvalido(
        'ubicacion.barrio',
        'Falta el campo obligatorio',
        null,
      );
    }

    final estadoRaw = json['estado'];

    if (estadoRaw is! Map<String, dynamic>) {
      throw CampoInvalido(
        'estado',
        'Debe ser un objeto JSON válido',
        estadoRaw,
      );
    }

    final estadoJson = estadoRaw;

    DateTime creadoEn;

    try {
      creadoEn = DateTime.parse(json['creadoEn'] as String).toUtc();
    } catch (_) {
      throw CampoInvalido(
        'creadoEn',
        'Debe ser una fecha válida en formato ISO 8601',
        json['creadoEn'],
      );
    }

    return Reporte(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String,
      ubicacion: Ubicacion(
        latitud: (ubicacionJson['latitud'] as num).toDouble(),
        longitud: (ubicacionJson['longitud'] as num).toDouble(),
        barrio: ubicacionJson['barrio'] as String,
      ),
      creadoEn: creadoEn,
      estado: _estadoFromJson(estadoJson),
      fotos:
          (json['fotos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );
  }

  static EstadoReporte _estadoFromJson(Map<String, dynamic> json) {
    final tipo = json['tipo'];

    switch (tipo) {
      case 'borrador':
        return const Borrador();

      case 'enviado':
        if (!json.containsKey('enviadoEn')) {
          throw const CampoInvalido(
            'enviadoEn',
            'Falta el campo obligatorio',
            null,
          );
        }

        try {
          return Enviado(DateTime.parse(json['enviadoEn'] as String).toUtc());
        } catch (_) {
          throw CampoInvalido(
            'enviadoEn',
            'Debe ser una fecha válida en formato ISO 8601',
            json['enviadoEn'],
          );
        }

      case 'en_revision':
        if (!json.containsKey('asignadoA')) {
          throw const CampoInvalido(
            'asignadoA',
            'Falta el campo obligatorio',
            null,
          );
        }

        return EnRevision(json['asignadoA'] as String);

      case 'resuelto':
        if (!json.containsKey('resueltoEn')) {
          throw const CampoInvalido(
            'resueltoEn',
            'Falta el campo obligatorio',
            null,
          );
        }

        try {
          return Resuelto(
            DateTime.parse(json['resueltoEn'] as String).toUtc(),
            json['evidencia'] as String,
          );
        } catch (_) {
          throw CampoInvalido(
            'resueltoEn',
            'Debe ser una fecha válida en formato ISO 8601',
            json['resueltoEn'],
          );
        }

      case 'rechazado':
        if (!json.containsKey('motivo')) {
          throw const CampoInvalido(
            'motivo',
            'Falta el campo obligatorio',
            null,
          );
        }

        return Rechazado(json['motivo'] as String);

      default:
        throw CampoInvalido('estado.tipo', 'Estado desconocido', tipo);
    }
  }
}
