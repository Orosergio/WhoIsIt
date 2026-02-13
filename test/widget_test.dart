import 'package:flutter_test/flutter_test.dart';

import 'package:whoisit/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const QinCalculatorApp());

    // Verify that the app starts and shows the initial "Me" state.
    expect(find.text('我'), findsOneWidget);
  });
}
