import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/application/services/appointment_services.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';
import 'package:smart_appointment/features/appointments/presentation/components/components.dart';

class AppointmentsPage extends HookConsumerWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointmentsState = ref.watch(appointmentServicesProvider);
    final searchController = useTextEditingController();
    useListenable(searchController);
    final now = DateTime.now();
    final currentMonth = useState(DateTime(now.year, now.month));

    return Scaffold(
      appBar: AppBar(title: Text('appointments'.tr())),
      body: appointmentsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => _LoadError(
          error: error,
          onRetry: () =>
              ref.read(appointmentServicesProvider.notifier).refresh(),
        ),
        data: (appointments) {
          final service = ref.read(appointmentServicesProvider.notifier);
          final monthAppointments = appointments.where(
            (appointment) =>
                appointment.appointmentDate.year == currentMonth.value.year &&
                appointment.appointmentDate.month == currentMonth.value.month,
          );
          final visibleAppointments = service.queryAppointments(
            monthAppointments,
            query: searchController.text,
          );
          final upcomingGroups = _groupAppointmentsByDay(
            visibleAppointments.where(
              (appointment) => appointment.appointmentDate.isAfter(now),
            ),
          );
          final pastGroups = _groupAppointmentsByDay(
            visibleAppointments.where(
              (appointment) => !appointment.appointmentDate.isAfter(now),
            ),
            descending: true,
          );
          final appointmentsByDate = <DateTime, int>{};
          for (final appointment in appointments) {
            final date = DateUtils.dateOnly(appointment.appointmentDate);
            appointmentsByDate.update(
              date,
              (count) => count + 1,
              ifAbsent: () => 1,
            );
          }

          return Column(
            children: [
              CustomCalendar(
                initialDate: currentMonth.value,
                dataList: appointmentsByDate.entries
                    .map(
                      (entry) => CalendarData(
                        entry.key,
                        appointmentCount: entry.value,
                      ),
                    )
                    .toList(growable: false),
                onDatePressed: (date) =>
                    context.push(RouteNames.customersName, extra: date),
                onMonthChanged: (date) {
                  currentMonth.value = DateTime(date.year, date.month);
                  unawaited(
                    ref.read(appointmentServicesProvider.notifier).refresh(),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 6),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'searchAppointments'.tr(),
                    isDense: true,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'clear'.tr(),
                            onPressed: searchController.clear,
                            icon: const Icon(Icons.close_rounded),
                          ),
                    border: OutlineInputBorder(
                      borderRadius: AppStyles.borderRadiusMd,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: upcomingGroups.isEmpty && pastGroups.isEmpty
                    ? _EmptyAppointments(
                        hasSearch: searchController.text.trim().isNotEmpty,
                      )
                    : AppointmentSchedule(
                        upcomingGroups: upcomingGroups,
                        pastGroups: pastGroups,
                        onAppointmentPressed: (appointment) => context.push(
                          RouteNames.appointmentFormName,
                          extra: appointment,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(RouteNames.appointmentFormName),
        child: const Icon(Icons.add),
      ),
    );
  }
}

List<AppointmentDayGroup> _groupAppointmentsByDay(
  Iterable<Appointment> appointments, {
  bool descending = false,
}) {
  final appointmentsByDay = <DateTime, List<Appointment>>{};
  for (final appointment in appointments) {
    final day = DateUtils.dateOnly(appointment.appointmentDate);
    appointmentsByDay.putIfAbsent(day, () => []).add(appointment);
  }

  final days = appointmentsByDay.keys.toList()
    ..sort((a, b) => descending ? b.compareTo(a) : a.compareTo(b));
  return [
    for (final day in days)
      AppointmentDayGroup(
        day: day,
        appointments: appointmentsByDay[day]!
          ..sort((a, b) {
            final byDate = descending
                ? b.appointmentDate.compareTo(a.appointmentDate)
                : a.appointmentDate.compareTo(b.appointmentDate);
            return byDate != 0
                ? byDate
                : a.appointmentId.compareTo(b.appointmentId);
          }),
      ),
  ];
}

class _EmptyAppointments extends StatelessWidget {
  const _EmptyAppointments({required this.hasSearch});

  final bool hasSearch;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SeparatedColumn(
        separatorBuilder: () => 6.vGap,
        padding: const EdgeInsets.all(24),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            hasSearch ? Icons.search_off_rounded : Icons.event_busy_rounded,
            size: 48,
            color: AppColors.textHintColor,
          ),
          6.vGap,
          Text(
            hasSearch ? 'noSearchResults'.tr() : 'noAppointments'.tr(),
            style: AppStyles.titleMedium,
          ),
          Text(
            hasSearch
                ? 'noSearchResultsDescription'.tr()
                : 'noAppointmentsDescription'.tr(),
            textAlign: TextAlign.center,
            style: AppStyles.bodyMedium.copyWith(
              color: AppColors.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('failedToLoadAppointments'.tr()),
            const SizedBox(height: 8),
            Text(error.toString(), textAlign: TextAlign.center),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text('retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
