import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';

abstract interface class AppointmentRepo {
  Future<List<Appointment>> getAll();

  Future<Appointment?> getById(String appointmentId);

  Future<void> create(Appointment appointment);

  Future<void> update(Appointment appointment);

  Future<void> delete(String appointmentId);
}
