import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/core/utils/date_time_picker_util.dart';

void main() {
  testWidgets('picks a date and time through the Material dialogs', (
    tester,
  ) async {
    DateTime? result;
    final initial = DateTime(2040, 5, 10, 9, 15);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await showCustomDateTimePicker(
                    context,
                    initialDate: initial,
                  );
                },
                child: const Text('Pick date and time'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Pick date and time'));
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byType(TimePickerDialog), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(result, initial);
  });
}
