import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';
import 'package:smart_appointment/features/appointments/domain/repositories/appointment_repo.dart';

Future<List<Appointment>> getAllAppointmentsUsecase(
  AppointmentRepo repo,
) async {
  return sortAppointmentsByDate(await repo.getAll());
}

Future<Appointment?> getAppointmentByIdUsecase(
  AppointmentRepo repo,
  String appointmentId,
) {
  return repo.getById(appointmentId);
}

Future<Appointment> createAppointmentUsecase(
  AppointmentRepo repo,
  Appointment appointment,
) async {
  _validateAppointmentId(appointment.appointmentId);
  final now = DateTime.now().toUtc();
  final createdAppointment = appointment.copyWith(
    createdAt: appointment.createdAt ?? now,
    updatedAt: appointment.updatedAt ?? now,
  );
  await repo.create(createdAppointment);
  return createdAppointment;
}

Future<Appointment> updateAppointmentUsecase(
  AppointmentRepo repo,
  Appointment appointment,
) async {
  _validateAppointmentId(appointment.appointmentId);
  final existingAppointment = await repo.getById(appointment.appointmentId);
  if (existingAppointment == null) {
    throw AppointmentException(
      'Appointment "${appointment.appointmentId}" does not exist.',
    );
  }

  final updatedAppointment = appointment.copyWith(
    createdAt:
        existingAppointment.createdAt ??
        appointment.createdAt ??
        DateTime.now().toUtc(),
    updatedAt: DateTime.now().toUtc(),
  );
  await repo.update(updatedAppointment);
  return updatedAppointment;
}

Future<void> deleteAppointmentUsecase(
  AppointmentRepo repo,
  String appointmentId,
) async {
  _validateAppointmentId(appointmentId);
  final appointment = await repo.getById(appointmentId);
  if (appointment == null) {
    throw AppointmentException('Appointment "$appointmentId" does not exist.');
  }
  await repo.delete(appointmentId);
}

List<Appointment> filterAppointmentsUsecase(
  Iterable<Appointment> appointments, {
  Gender? gender,
  DateTime? appointmentDate,
}) {
  return sortAppointmentsByDate(
    appointments.where((appointment) {
      final matchesGender =
          gender == null || appointment.customerGender == gender;
      final matchesDate =
          appointmentDate == null ||
          (appointment.appointmentDate.year == appointmentDate.year &&
              appointment.appointmentDate.month == appointmentDate.month &&
              appointment.appointmentDate.day == appointmentDate.day);
      return matchesGender && matchesDate;
    }),
  );
}

List<Appointment> searchAppointmentsUsecase(
  Iterable<Appointment> appointments,
  String query,
) {
  final normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) return sortAppointmentsByDate(appointments);

  return sortAppointmentsByDate(
    appointments.where((appointment) {
      return appointment.customerName.toLowerCase().contains(normalizedQuery) ||
          appointment.customerPhone.toLowerCase().contains(normalizedQuery) ||
          appointment.address.toLowerCase().contains(normalizedQuery);
    }),
  );
}

List<Appointment> filterAndSearchAppointmentsUsecase(
  Iterable<Appointment> appointments, {
  String query = '',
  Gender? gender,
  DateTime? appointmentDate,
}) {
  final filteredAppointments = filterAppointmentsUsecase(
    appointments,
    gender: gender,
    appointmentDate: appointmentDate,
  );
  return searchAppointmentsUsecase(filteredAppointments, query);
}

List<Appointment> sortAppointmentsByDate(Iterable<Appointment> appointments) {
  final sortedAppointments = List<Appointment>.of(appointments);
  sortedAppointments.sort((a, b) {
    final byDate = a.appointmentDate.compareTo(b.appointmentDate);
    return byDate != 0 ? byDate : a.appointmentId.compareTo(b.appointmentId);
  });
  return sortedAppointments;
}

void _validateAppointmentId(String appointmentId) {
  if (appointmentId.trim().isEmpty) {
    throw ArgumentError.value(
      appointmentId,
      'appointmentId',
      'Must not be empty.',
    );
  }
}
