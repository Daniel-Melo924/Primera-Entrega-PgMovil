sealed class EstadoReporte {
  const EstadoReporte();

  bool get sePuedeEditar;
  String get etiqueta;
}

class Borrador extends EstadoReporte {
  const Borrador();

  @override
  bool get sePuedeEditar => true;

  @override
  String get etiqueta => 'Borrador';
}

class Enviado extends EstadoReporte {
  final DateTime enviadoEn;

  const Enviado(this.enviadoEn);

  @override
  bool get sePuedeEditar => false;

  @override
  String get etiqueta => 'Enviado';
}

class EnRevision extends EstadoReporte {
  final String asignadoA;

  const EnRevision(this.asignadoA);

  @override
  bool get sePuedeEditar => false;

  @override
  String get etiqueta => 'En revisión';
}

class Resuelto extends EstadoReporte {
  final DateTime resueltoEn;
  final String evidencia;

  const Resuelto(this.resueltoEn, this.evidencia);

  @override
  bool get sePuedeEditar => false;

  @override
  String get etiqueta => 'Resuelto';
}

class Rechazado extends EstadoReporte {
  final String motivo;

  const Rechazado(this.motivo);

  @override
  bool get sePuedeEditar => true;

  @override
  String get etiqueta => 'Rechazado: $motivo';
}
