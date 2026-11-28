import 'package:flutter_test/flutter_test.dart';
import 'package:speakup/main.dart';

void main() {
  testWidgets('SpeakUp app renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SpeakUpApp());
    expect(find.text('SpeakUp!'), findsOneWidget);
  });
}
