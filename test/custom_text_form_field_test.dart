import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/core/presentation/widgets/custom_text_form_field.dart';

void main() {
  testWidgets('uses underline borders without a filled background', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextFormField(controller),
        ),
      ),
    );

    final decorator = tester.widget<InputDecorator>(find.byType(InputDecorator));
    expect(decorator.decoration.filled, isFalse);
    expect(decorator.decoration.border, isA<UnderlineInputBorder>());
    expect(decorator.decoration.enabledBorder, isA<UnderlineInputBorder>());
    expect(decorator.decoration.focusedBorder, isA<UnderlineInputBorder>());
    expect(decorator.decoration.errorBorder, isA<UnderlineInputBorder>());
    expect(decorator.decoration.isDense, isTrue);
    expect(decorator.decoration.contentPadding, EdgeInsets.zero);
  });

  testWidgets('passes common input options to the underlying field', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextFormField(
            controller,
            hintText: 'Enter name',
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.sentences,
            prefixIcon: const Icon(Icons.person),
            readOnly: true,
          ),
        ),
      ),
    );

    final field = tester.widget<TextField>(find.byType(TextField));
    final decorator = tester.widget<InputDecorator>(find.byType(InputDecorator));
    expect(field.keyboardType, TextInputType.name);
    expect(field.textInputAction, TextInputAction.done);
    expect(field.textCapitalization, TextCapitalization.sentences);
    expect(field.readOnly, isTrue);
    expect(decorator.decoration.hintText, 'Enter name');
    expect(decorator.decoration.prefixIcon, isA<Icon>());
  });
}
