import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/presentation/buttons/custom_dropdown.dart';

void main() {
  testWidgets('matches the form picker height and border radius', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: CustomDropdown<String>(
              value: 'One',
              items: const ['One', 'Two'],
              onChanged: (_) {},
              width: 240,
            ),
          ),
        ),
      ),
    );

    final field = find.byType(DropdownButtonFormField<String>);
    expect(tester.getSize(field), const Size(240, 45));

    final decorator = tester.widget<InputDecorator>(find.byType(InputDecorator));
    final border = decorator.decoration.enabledBorder! as OutlineInputBorder;
    expect(border.borderRadius, AppStyles.borderRadiusMd);
    expect(tester.getSize(find.byType(InputDecorator)).height, 45);
  });
}
