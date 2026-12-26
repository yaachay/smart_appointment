import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_appointment/features/about_us/presentation/about_us_page.dart';
import 'package:smart_appointment/features/appointment_form/presentation/appointment_form_page.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';
import 'package:smart_appointment/features/appointments/presentation/appointments_page.dart';
import 'package:smart_appointment/features/contact_us/presentation/contact_us_page.dart';
import 'package:smart_appointment/features/customers/presentation/customers_page.dart';
import 'package:smart_appointment/features/faqs/presentation/faqs_page.dart';
import 'package:smart_appointment/features/home/presentation/home_page.dart';
import 'package:smart_appointment/features/notifications/presentation/notifications_page.dart';

import '../../features/settings/presentation/settings_page.dart';
import '../theme/app_colors.dart';
import 'route_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.home,
  routes: [
    GoRoute(path: '/', redirect: (context, state) => RouteNames.home),
    GoRoute(
      path: RouteNames.home,
      name: RouteNames.homeName,
      builder: (context, state) => _themeAwarePage(HomePage.new),
    ),
    GoRoute(
      path: RouteNames.appointments,
      name: RouteNames.appointmentsName,
      builder: (context, state) => _themeAwarePage(AppointmentsPage.new),
    ),
    GoRoute(
      path: RouteNames.customers,
      name: RouteNames.customersName,
      builder: (context, state) {
        final extra = state.extra;
        if (extra == null) {
          return _themeAwarePage(CustomersPage.new);
        }
        if (extra is! DateTime) {
          throw ArgumentError.value(
            extra,
            'state.extra',
            'Expected a DateTime.',
          );
        }
        return _themeAwarePage(() => CustomersPage(initialDate: extra));
      },
    ),
    GoRoute(
      path: RouteNames.aboutUs,
      name: RouteNames.aboutUsName,
      builder: (context, state) => _themeAwarePage(AboutUsPage.new),
    ),
    GoRoute(
      path: RouteNames.contactUs,
      name: RouteNames.contactUsName,
      builder: (context, state) => _themeAwarePage(ContactUsPage.new),
    ),
    GoRoute(
      path: RouteNames.faqs,
      name: RouteNames.faqsName,
      builder: (context, state) => _themeAwarePage(FAQsPage.new),
    ),
    GoRoute(
      path: RouteNames.notifications,
      name: RouteNames.notificationsName,
      builder: (context, state) => _themeAwarePage(NotificationsPage.new),
    ),
    GoRoute(
      path: RouteNames.appointmentForm,
      name: RouteNames.appointmentFormName,
      builder: (context, state) {
        final extra = state.extra;
        if (extra == null) {
          return _themeAwarePage(AppointmentFormPage.new);
        }
        if (extra is! Appointment) {
          throw ArgumentError.value(
            extra,
            'state.extra',
            'Expected a Appointment.',
          );
        }
        return _themeAwarePage(() => AppointmentFormPage(appointment: extra));
      },
    ),
    GoRoute(
      path: RouteNames.settings,
      name: RouteNames.settingsName,
      builder: (context, state) => _themeAwarePage(SettingsPage.new),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: Text('somethingWentWrong'.tr())),
    body: Center(child: Text(state.error?.toString() ?? 'unknownError'.tr())),
  ),
);

Widget _themeAwarePage(Widget Function() buildPage) {
  return ValueListenableBuilder<Brightness>(
    valueListenable: AppColors.brightnessNotifier,
    builder: (context, _, _) => buildPage(),
  );
}
