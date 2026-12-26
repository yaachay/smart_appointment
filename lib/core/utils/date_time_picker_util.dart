import 'package:flutter/material.dart';

//? pick date
Future<DateTime?> showCustomDatePicker(
  BuildContext context, {
  DateTime? initialDate,
}) async {
  final firstDate = DateTime(2000);
  final lastDate = DateTime(2100, 12, 31);
  final picked = await showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    builder: (context, child) {
      return Localizations.override(
        context: context,
        locale: const Locale('en', 'US'),
        child: MediaQuery(data: MediaQuery.of(context), child: child!),
      );
    },
  );
  return picked;
}

//? pick time
Future<TimeOfDay?> showCustomTimePicker(
  BuildContext context, {
  required TimeOfDay initialTime,
}) async {
  final picked = await showTimePicker(
    context: context,
    initialTime: initialTime,
    builder: (context, child) {
      return Localizations.override(
        context: context,
        locale: const Locale('en', 'US'),
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        ),
      );
    },
  );
  return picked;
}

//? pick date and time
Future<DateTime?> showCustomDateTimePicker(
  BuildContext context, {
  DateTime? initialDate,
}) async {
  final date = await showCustomDatePicker(context, initialDate: initialDate);
  if (date == null || !context.mounted) return null;

  final time = await showCustomTimePicker(
    context,
    initialTime: TimeOfDay.fromDateTime(DateTime.now()),
  );
  if (time == null) return null;

  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}
