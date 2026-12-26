import 'package:smart_appointment/features/appointments/domain/models/models.dart';

class AppointmentDayGroup {
  const AppointmentDayGroup({required this.day, required this.appointments});

  final DateTime day;
  final List<Appointment> appointments;
}
