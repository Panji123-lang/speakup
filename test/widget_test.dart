import 'package:flutter_test/flutter_test.dart';
import 'package:speakup/main.dart';

void main() {
  testWidgets('SpeakUp app renders navigation shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SpeakUpApp());
    expect(find.text('Beranda'), findsOneWidget);
  });
}
