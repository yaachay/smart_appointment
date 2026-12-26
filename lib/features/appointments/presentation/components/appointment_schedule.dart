import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';
import 'package:smart_appointment/features/appointments/presentation/components/components.dart';
import 'package:smart_appointment/features/appointments/presentation/widgets/widgets.dart';

class AppointmentSchedule extends StatelessWidget {
  const AppointmentSchedule({
    super.key,
    required this.upcomingGroups,
    required this.pastGroups,
    required this.onAppointmentPressed,
  });

  final List<AppointmentDayGroup> upcomingGroups;
  final List<AppointmentDayGroup> pastGroups;
  final ValueChanged<Appointment> onAppointmentPressed;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 4, 15, 20),
      children: [
        if (upcomingGroups.isNotEmpty) ...[
          ScheduleSectionTitle('upcomingAppointments'.tr()),
          for (final group in upcomingGroups)
            AppointmentDayComponent(
              group: group,
              onAppointmentPressed: onAppointmentPressed,
            ),
        ],
        if (pastGroups.isNotEmpty) ...[
          ScheduleSectionTitle('pastAppointments'.tr()),
          for (final group in pastGroups)
            AppointmentDayComponent(
              group: group,
              onAppointmentPressed: onAppointmentPressed,
            ),
        ],
      ],
    );
  }
}
