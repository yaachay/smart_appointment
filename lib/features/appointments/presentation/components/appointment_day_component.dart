import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';
import 'package:smart_appointment/features/appointments/presentation/widgets/widgets.dart';

class AppointmentDayComponent extends HookWidget {
  const AppointmentDayComponent({
    super.key,
    required this.group,
    required this.onAppointmentPressed,
  });

  final AppointmentDayGroup group;
  final ValueChanged<Appointment> onAppointmentPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(group.day.format, style: AppStyles.titleSmall),
          ),
          for (var index = 0; index < group.appointments.length; index++) ...[
            AppointmentTile(
              appointment: group.appointments[index],
              onPressed: () => onAppointmentPressed(group.appointments[index]),
            ),
            if (index < group.appointments.length - 1)
              const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
