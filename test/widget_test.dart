import 'package:flutter_test/flutter_test.dart';
import 'package:aura_app_eabf1/main.dart';

void main() {
  testWidgets('App should launch', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AuraApp());

    // Verify that our app launches.
    expect(find.text('AURA'), findsOneWidget);
  });
}