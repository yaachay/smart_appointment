import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/application/services/appointment_services.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';
import 'package:smart_appointment/features/appointments/presentation/appointments_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets(
    'groups current-month appointments, searches, and refreshes on month change',
    (tester) async {
      final now = DateTime.now();
      final nextMonth = DateTime(now.year, now.month + 1, 5, 9);
      final service = _TestAppointmentServices([
        _appointment(
          'appointment-1',
          'Past older',
          now.subtract(const Duration(hours: 2)),
        ),
        _appointment(
          'appointment-2',
          'Upcoming later',
          now.add(const Duration(hours: 2)),
        ),
        _appointment(
          'appointment-3',
          'Past recent',
          now.subtract(const Duration(hours: 1)),
        ),
        _appointment(
          'appointment-4',
          'Upcoming nearest',
          now.add(const Duration(hours: 1)),
        ),
        _appointment('appointment-5', 'Next month', nextMonth),
      ]);
      await _pumpAppointmentsPage(tester, service);

      expect(find.text('Upcoming appointments'), findsOneWidget);
      expect(find.text('Past appointments'), findsOneWidget);
      expect(find.text('Next month'), findsNothing);
      expect(
        tester.getTopLeft(find.text('Upcoming nearest')).dy,
        lessThan(tester.getTopLeft(find.text('Upcoming later')).dy),
      );
      expect(
        tester.getTopLeft(find.text('Upcoming later')).dy,
        lessThan(tester.getTopLeft(find.text('Past recent')).dy),
      );
      expect(
        tester.getTopLeft(find.text('Past recent')).dy,
        lessThan(tester.getTopLeft(find.text('Past older')).dy),
      );

      await tester.enterText(find.byType(TextField), 'older');
      await tester.pumpAndSettle();
      expect(find.text('Past older'), findsOneWidget);
      expect(find.text('Past recent'), findsNothing);

      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
      expect(service.refreshCount, 1);
      expect(find.text('Next month'), findsOneWidget);
      expect(find.text('Upcoming nearest'), findsNothing);
    },
  );
}

Future<void> _pumpAppointmentsPage(
  WidgetTester tester,
  _TestAppointmentServices service,
) async {
  tester.view.physicalSize = const Size(800, 2400);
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
            overrides: [
              appointmentServicesProvider.overrideWith(() => service),
            ],
            child: const AppointmentsPage(),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _TestAppointmentServices extends AppointmentServices {
  _TestAppointmentServices(this.appointments);

  final List<Appointment> appointments;
  var refreshCount = 0;

  @override
  Future<List<Appointment>> build() async => appointments;

  @override
  Future<void> refresh() async {
    refreshCount++;
  }
}

Appointment _appointment(String id, String name, DateTime date) {
  return Appointment(
    appointmentId: id,
    customerName: name,
    customerPhone: '+959405999313',
    customerGender: Gender.male,
    customerAvator: null,
    customerDOB: null,
    appointmentDate: date,
    address: 'Ann, Rakhine',
  );
}
