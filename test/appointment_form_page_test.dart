import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/core/enums/gender.dart';
import 'package:smart_appointment/features/appointment_form/presentation/appointment_form_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('validates required fields and phone format', (tester) async {
    await _pumpForm(tester, const AppointmentFormPage());

    expect(find.byType(AppointmentFormPage), findsOneWidget);
    expect(find.byType(Form), findsOneWidget);
    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), 'Sample Customer');
    await tester.enterText(fields.at(1), '1234567890');
    await tester.enterText(fields.at(2), 'Sample address');

    await tester.ensureVisible(find.text('Add Appointment'));
    await tester.tap(find.text('Add Appointment'));
    await tester.pumpAndSettle();
    expect(find.text('Please select gender.'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<Gender>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Male'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Add Appointment'));
    await tester.tap(find.text('Add Appointment'));
    await tester.pumpAndSettle();
    expect(find.text('Please select appointment date.'), findsOneWidget);

    await tester.enterText(fields.at(1), '123abc4567');
    await tester.ensureVisible(find.text('Add Appointment'));
    await tester.tap(find.text('Add Appointment'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a valid phone number.'), findsOneWidget);
  });
}

Future<void> _pumpForm(WidgetTester tester, AppointmentFormPage page) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US')],
      fallbackLocale: const Locale('en', 'US'),
      path: 'assets/translations',
      child: Builder(
        builder: (context) => MaterialApp(
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          home: ProviderScope(child: page),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
