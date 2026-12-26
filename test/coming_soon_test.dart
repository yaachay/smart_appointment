import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/core/presentation/widgets/coming_soon.dart';

void main() {
  testWidgets('shows configurable coming-soon content in a card', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ComingSoon(
            title: 'Feature coming soon',
            description: 'We are preparing this feature.',
            icon: Icons.notifications_active_outlined,
            accentColor: Colors.teal,
          ),
        ),
      ),
    );

    expect(find.text('Feature coming soon'), findsOneWidget);
    expect(find.text('We are preparing this feature.'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_active_outlined), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
