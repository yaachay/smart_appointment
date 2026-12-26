import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/core/presentation/widgets/custom_expansion_tile.dart';
import 'package:smart_appointment/features/faqs/domain/models/models.dart';
import 'package:smart_appointment/features/faqs/presentation/widgets/faq_item.dart';

void main() {
  testWidgets('custom expansion tile reveals and hides its child', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomExpansionTile.text(
            title: 'Question',
            child: Text('Answer'),
          ),
        ),
      ),
    );

    expect(find.text('Answer'), findsNothing);

    await tester.tap(find.text('Question'));
    await tester.pumpAndSettle();
    expect(find.text('Answer'), findsOneWidget);

    await tester.tap(find.text('Question'));
    await tester.pumpAndSettle();
    expect(find.text('Answer'), findsNothing);
  });

  testWidgets('FAQ item shows its answer when expanded', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FAQItem(
            FAQ(
              icon: Icons.help_outline,
              question: 'How does it work?',
              answer: 'The answer is shown after expanding.',
            ),
          ),
        ),
      ),
    );

    expect(find.text('The answer is shown after expanding.'), findsNothing);
    await tester.tap(find.text('How does it work?'));
    await tester.pumpAndSettle();

    expect(find.text('The answer is shown after expanding.'), findsOneWidget);
  });
}
