import 'package:flutter_test/flutter_test.dart';
import 'package:mi_primer_app/main.dart';

void main() {
  testWidgets('la aplicación muestra el título Reportes', (tester) async {
    await tester.pumpWidget(const MiApp());

    expect(find.text('Reportes'), findsOneWidget);
  });
}
