import 'package:flutter_test/flutter_test.dart';
import 'package:aseguirsalud/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AseguirSaludApp()); // ✅ corregido

    expect(find.text('AseguirSalud'), findsOneWidget);
    expect(find.text('Selecciona una opción'), findsOneWidget);
  });
}