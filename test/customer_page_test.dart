import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/application/services/appointment_services.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';
import 'package:smart_appointment/features/customers/presentation/customers_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('search and gender filters update the customer list', (
    tester,
  ) async {
    await _pumpCustomersPage(tester);

    expect(find.text('Aung Aung'), findsOneWidget);
    final searchField = find.byType(TextField);
    final searchDecorator = tester.widget<InputDecorator>(
      find.descendant(of: searchField, matching: find.byType(InputDecorator)),
    );
    expect(tester.getSize(searchField).height, 44);
    expect(
      (searchDecorator.decoration.enabledBorder! as OutlineInputBorder)
          .borderSide
          .color,
      AppColors.primary.withValues(alpha: 0.6),
    );

    await tester.enterText(find.byType(TextField), 'not a customer');
    await tester.pumpAndSettle();
    expect(find.text('Aung Aung'), findsNothing);
    expect(find.text('No results found.'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear'));
    await tester.pumpAndSettle();
    expect(find.text('Aung Aung'), findsOneWidget);

    final filterButton = find.byIcon(Icons.filter_list_rounded);
    await tester.tap(filterButton);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Gender')).dy,
      lessThan(
        tester.getTopLeft(find.byType(DropdownButtonFormField<String>)).dy,
      ),
    );
    expect(
      tester.getTopLeft(find.text('Appointment Date')).dy,
      lessThan(tester.getTopLeft(find.byType(OutlinedButton)).dy),
    );
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Aung Aung'), findsNothing);

    await tester.tap(filterButton);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All customers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Aung Aung'), findsOneWidget);
  });
}

Future<void> _pumpCustomersPage(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 1400);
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
              appointmentServicesProvider.overrideWith(
                _TestAppointmentServices.new,
              ),
            ],
            child: const CustomersPage(),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _TestAppointmentServices extends AppointmentServices {
  @override
  Future<List<Appointment>> build() async => [
    Appointment(
      appointmentId: 'appointment-1',
      customerName: 'Aung Aung',
      customerPhone: '+959405999313',
      customerGender: Gender.male,
      customerAvator: null,
      customerDOB: DateTime(2001, 3, 1),
      appointmentDate: DateTime.now(),
      address: 'Ann, Rakhine',
    ),
  ];
}
