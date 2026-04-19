import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weight_app/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Must wrap in ProviderScope for Riverpod
    await tester.pumpWidget(const ProviderScope(child: DigitalAgronomistApp()));

    // Verify that our core dashboard content is present
    expect(find.text('সঠিক ওজন নির্ধারক'), findsOneWidget);
    expect(find.text('ক্যালকুলেটর'), findsOneWidget);
  });
}
