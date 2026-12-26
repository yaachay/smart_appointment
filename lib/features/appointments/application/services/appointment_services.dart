import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';
import 'package:smart_appointment/features/appointments/domain/repositories/appointment_repo.dart';
import 'package:smart_appointment/features/appointments/infrastructure/repositories/appointment_repo_impl.dart';
import 'package:smart_appointment/features/appointments/infrastructure/usecases/appointment_usecase.dart'
    as usecases;

final appointmentServicesProvider =
    AsyncNotifierProvider<AppointmentServices, List<Appointment>>(
      AppointmentServices.new,
    );

class AppointmentServices extends AsyncNotifier<List<Appointment>> {
  @override
  Future<List<Appointment>> build() {
    return usecases.getAllAppointmentsUsecase(_repository());
  }

  Future<Appointment?> getAppointmentById(String appointmentId) {
    return usecases.getAppointmentByIdUsecase(_repository(), appointmentId);
  }

  Future<Appointment> createAppointment(Appointment appointment) async {
    final appointments = await future;
    final createdAppointment = await usecases.createAppointmentUsecase(
      _repository(),
      appointment,
    );
    state = AsyncData(
      usecases.sortAppointmentsByDate([...appointments, createdAppointment]),
    );
    return createdAppointment;
  }

  Future<Appointment> updateAppointment(Appointment appointment) async {
    final appointments = await future;
    final updatedAppointment = await usecases.updateAppointmentUsecase(
      _repository(),
      appointment,
    );
    state = AsyncData(
      usecases.sortAppointmentsByDate([
        ...appointments.where(
          (current) =>
              current.appointmentId != updatedAppointment.appointmentId,
        ),
        updatedAppointment,
      ]),
    );
    return updatedAppointment;
  }

  Future<void> deleteAppointment(String appointmentId) async {
    final appointments = await future;
    await usecases.deleteAppointmentUsecase(_repository(), appointmentId);
    state = AsyncData(
      appointments
          .where((appointment) => appointment.appointmentId != appointmentId)
          .toList(growable: false),
    );
  }

  List<Appointment> filterAppointments(
    Iterable<Appointment> appointments, {
    Gender? gender,
    DateTime? appointmentDate,
  }) {
    return usecases.filterAppointmentsUsecase(
      appointments,
      gender: gender,
      appointmentDate: appointmentDate,
    );
  }

  List<Appointment> searchAppointments(
    Iterable<Appointment> appointments,
    String query,
  ) {
    return usecases.searchAppointmentsUsecase(appointments, query);
  }

  List<Appointment> queryAppointments(
    Iterable<Appointment> appointments, {
    String query = '',
    Gender? gender,
    DateTime? appointmentDate,
  }) {
    return usecases.filterAndSearchAppointmentsUsecase(
      appointments,
      query: query,
      gender: gender,
      appointmentDate: appointmentDate,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => usecases.getAllAppointmentsUsecase(_repository()),
    );
  }

  AppointmentRepo _repository() =>
      AppointmentRepoImpl(ref.read(appointmentBoxProvider));
}
