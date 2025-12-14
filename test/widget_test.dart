import 'package:flutter_test/flutter_test.dart';
import 'package:ciphers/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CryptoApp());

    // Verify that the home screen title is present.
    expect(find.text('Crypto Ciphers'), findsOneWidget);
  });
}
