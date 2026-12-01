import 'package:flutter_test/flutter_test.dart';
import 'package:peduli_lingkungan/main.dart';

void main() {
  testWidgets('Smoke test render main app', (WidgetTester tester) async {
    await tester.pumpWidget(const PeduliLingkunganApp());
    expect(find.text('LestariAI Neglasari'), findsOneWidget);
  });
}
