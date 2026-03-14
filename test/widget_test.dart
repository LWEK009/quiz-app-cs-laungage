import 'package:flutter_test/flutter_test.dart';
import 'package:flash_quiz/main.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FlashQuizApp());
    expect(find.text('FlashQuiz'), findsOneWidget);
  });
}
