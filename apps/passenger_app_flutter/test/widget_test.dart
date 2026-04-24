import 'package:flutter_test/flutter_test.dart';

import 'package:passenger_app_flutter/main.dart';

void main() {
  testWidgets('shows the passenger prototype shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SncftPrototypeApp());

    expect(find.text('Prototype voyageur'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
  });
}
