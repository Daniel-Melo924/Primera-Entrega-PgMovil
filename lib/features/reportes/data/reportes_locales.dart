import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/domain/reporte.dart';
import 'package:mi_primer_app/features/reportes/domain/reportes_repository.dart';

typedef LectorDeAssets = Future<String> Function(String ruta);

class ReportesLocales implements ReportesRepository {
  ReportesLocales({
    LectorDeAssets? lector,
    this.ruta = 'assets/data/reportes.json',
  }) : _lector = lector ?? rootBundle.loadString;

  final LectorDeAssets _lector;
  final String ruta;

  List<Reporte>? _cache;

  @override
  Future<List<Reporte>> obtenerTodos() async {
    final guardado = _cache;

    if (guardado != null) {
      return guardado;
    }

    final crudo = await _lector(ruta);
    final decodificado = jsonDecode(crudo);

    if (decodificado is! List) {
      throw const CampoInvalido(
        '(raíz)',
        'el archivo debe contener una lista',
        null,
      );
    }

    final reportes = decodificado
        .map((e) => Reporte.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);

    _cache = reportes;

    return reportes;
  }

  @override
  Future<Reporte?> obtenerPorId(String id) async {
    final reportes = await obtenerTodos();

    for (final reporte in reportes) {
      if (reporte.id == id) {
        return reporte;
      }
    }

    return null;
  }
}
