import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/core/presentation/widgets/dotted_border.dart';

void main() {
  testWidgets('paints a customizable dotted border around its child', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: DottedBorder(
            color: Colors.red,
            strokeWidth: 2,
            dashPattern: const [2, 1, 3],
            borderRadius: BorderRadius.circular(8),
            padding: const EdgeInsets.all(6),
            child: const SizedBox(width: 60, height: 40),
          ),
        ),
      ),
    );

    expect(find.byType(DottedBorder), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(DottedBorder),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(DottedBorder)), const Size(72, 52));
  });
}
