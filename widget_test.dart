import 'package:flutter_test/flutter_test.dart';
import 'package:sehat_buddy/main.dart';

void main() {
  testWidgets('SehatBuddy test', (WidgetTester tester) async {
    await tester.pumpWidget(const SehatBuddy());

    expect(find.byType(SehatBuddy), findsOneWidget);
  });
}
