import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';
import 'package:smart_appointment/features/appointments/domain/repositories/appointment_repo.dart';

class AppointmentRepoImpl implements AppointmentRepo {
  const AppointmentRepoImpl(this._box);

  final Box<dynamic> _box;

  @override
  Future<List<Appointment>> getAll() async {
    return _box.values.map((value) {
      if (value is! Appointment) {
        throw const AppointmentException(
          'The appointments box contains an invalid value.',
        );
      }
      return value;
    }).toList(growable: false);
  }

  @override
  Future<Appointment?> getById(String appointmentId) async {
    _validateAppointmentId(appointmentId);
    final value = _box.get(appointmentId);
    if (value == null) return null;
    if (value is! Appointment) {
      throw const AppointmentException(
        'The appointments box contains an invalid value.',
      );
    }
    return value;
  }

  @override
  Future<void> create(Appointment appointment) async {
    _validateAppointmentId(appointment.appointmentId);
    if (_box.containsKey(appointment.appointmentId)) {
      throw AppointmentException(
        'Appointment "${appointment.appointmentId}" already exists.',
      );
    }
    await _box.put(appointment.appointmentId, appointment);
  }

  @override
  Future<void> update(Appointment appointment) async {
    _validateAppointmentId(appointment.appointmentId);
    if (!_box.containsKey(appointment.appointmentId)) {
      throw AppointmentException(
        'Appointment "${appointment.appointmentId}" does not exist.',
      );
    }
    await _box.put(appointment.appointmentId, appointment);
  }

  @override
  Future<void> delete(String appointmentId) async {
    _validateAppointmentId(appointmentId);
    await _box.delete(appointmentId);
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
}
