// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:unified_health_alliance/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const UnifiedHealthAllianceApp());

    // Verify that the splash screen is shown with UHA text.
    expect(find.text('UHA'), findsOneWidget);
    expect(find.text('UNIVERSAL HEALTH APP'), findsOneWidget);

    // Wait for the navigation timer to finish
    await tester.pump(const Duration(seconds: 4));
  });
}
