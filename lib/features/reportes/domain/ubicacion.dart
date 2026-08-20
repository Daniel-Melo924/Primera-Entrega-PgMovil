class Ubicacion {
  final double latitud;
  final double longitud;
  final String barrio;

  const Ubicacion({
    required this.latitud,
    required this.longitud,
    required this.barrio,
  });

  @override
  bool operator ==(Object other) {
    return other is Ubicacion &&
        other.latitud == latitud &&
        other.longitud == longitud &&
        other.barrio == barrio;
  }

  @override
  int get hashCode => Object.hash(latitud, longitud, barrio);
}
