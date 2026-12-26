import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/core/presentation/widgets/custom_calendar.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('dims adjacent-month dates and hides them when disabled', (
    tester,
  ) async {
    await _pumpCalendar(tester, showDaysOfOtherMonths: true);

    _expectDimmedAdjacentDates(tester);
    expect(
      find.descendant(
        of: find.byType(CustomCalendar),
        matching: find.text('1'),
      ),
      findsNWidgets(2),
    );

    await tester.pumpWidget(_calendarApp(showDaysOfOtherMonths: false));
    await tester.pumpAndSettle();
    final dimmedCells = tester
        .widgetList<Opacity>(
          find.descendant(
            of: find.byType(CustomCalendar),
            matching: find.byType(Opacity),
          ),
        )
        .where((opacity) => opacity.opacity < 1)
        .toList();

    expect(dimmedCells, isEmpty);
    expect(
      find.descendant(
        of: find.byType(CustomCalendar),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );
  });
}

void _expectDimmedAdjacentDates(WidgetTester tester) {
  final dimmedCells = tester
      .widgetList<Opacity>(
        find.descendant(
          of: find.byType(CustomCalendar),
          matching: find.byType(Opacity),
        ),
      )
      .where((opacity) => opacity.opacity < 1)
      .toList();

  expect(dimmedCells, hasLength(4));
  expect(dimmedCells.every((opacity) => opacity.opacity == 0.4), isTrue);
}

Future<void> _pumpCalendar(
  WidgetTester tester, {
  required bool showDaysOfOtherMonths,
}) async {
  tester.view.physicalSize = const Size(800, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    _calendarApp(showDaysOfOtherMonths: showDaysOfOtherMonths),
  );
  await tester.pumpAndSettle();
}

Widget _calendarApp({required bool showDaysOfOtherMonths}) {
  return EasyLocalization(
    supportedLocales: const [Locale('en', 'US')],
    fallbackLocale: const Locale('en', 'US'),
    path: 'assets/translations',
    child: Builder(
      builder: (context) => MaterialApp(
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        home: Scaffold(
          body: CustomCalendar(
            initialDate: DateTime(2026, 12, 1),
            showDaysOfOtherMonths: showDaysOfOtherMonths,
          ),
        ),
      ),
    ),
  );
}
