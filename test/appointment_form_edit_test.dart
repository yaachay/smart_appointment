import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/core/enums/gender.dart';
import 'package:smart_appointment/features/appointment_form/presentation/appointment_form_page.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('prefills the form when editing an appointment', (
    tester,
  ) async {
    final appointment = Appointment(
      appointmentId: 'appointment-1',
      customerName: 'Sample Customer',
      customerPhone: '+12025550123',
      customerGender: Gender.male,
      customerAvator: null,
      customerDOB: null,
      appointmentDate: DateTime(2040, 5, 10, 9),
      address: 'Sample address',
    );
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
            home: ProviderScope(
              child: AppointmentFormPage(appointment: appointment),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    expect(
      tester.widget<TextFormField>(fields.at(0)).controller!.text,
      'Sample Customer',
    );
    expect(
      tester.widget<TextFormField>(fields.at(1)).controller!.text,
      '+12025550123',
    );

  });
}
