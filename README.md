# Reportes Comunitarios

Aplicación móvil para registrar y consultar reportes de problemas en la comunidad, como huecos, luminarias dañadas y fugas de agua.

El proyecto modela los reportes mediante una entidad principal, una ubicación como objeto de valor y diferentes estados del reporte.

## El dominio

- `Reporte` — entidad principal. Identidad: `id`.
- `Ubicacion` — objeto de valor que representa latitud, longitud y barrio.
- `EstadoReporte` — estados sellados: Borrador, Enviado, EnRevision, Resuelto y Rechazado.

Los datos de los reportes se cargan desde un archivo JSON local.

Se utiliza `freezed` para generar la implementación de la entidad `Reporte`, reducir código repetitivo y facilitar la igualdad y el uso de `copyWith`.

## Cómo correrlo

```bash
flutter pub get
flutter test
flutter run