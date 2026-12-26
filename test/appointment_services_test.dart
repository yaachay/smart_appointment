import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/application/services/appointment_services.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory hiveDirectory;

  setUpAll(() async {
    hiveDirectory = await Directory.systemTemp.createTemp(
      'appointment-services-test-',
    );
    Hive.init(hiveDirectory.path);
    Hive.registerAdapter(GenderAdapter());
    Hive.registerAdapter(AppointmentAdapter());
    await Hive.openBox<dynamic>(HiveBoxes.appointments);
  });

  setUp(() async {
    await Hive.box<dynamic>(HiveBoxes.appointments).clear();
  });

  tearDownAll(() async {
    await Hive.close();
    await hiveDirectory.delete(recursive: true);
  });

  test('creates, updates, and deletes persisted appointments', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final service = container.read(appointmentServicesProvider.notifier);
    final original = _appointment(
      id: 'appointment-1',
      name: 'Original Name',
      date: DateTime(2040, 5, 10, 9),
    );

    await service.createAppointment(original);
    final persisted = await service.getAppointmentById(original.appointmentId);
    expect(persisted?.customerName, original.customerName);
    expect(persisted?.createdAt, isNotNull);
    expect(persisted?.updatedAt, isNotNull);

    final updated = await service.updateAppointment(
      original.copyWith(customerName: 'Updated Name'),
    );
    expect(updated.customerName, 'Updated Name');
    expect(updated.createdAt, isNotNull);
    expect(updated.updatedAt, isNotNull);

    await service.deleteAppointment(original.appointmentId);
    expect(await service.getAppointmentById(original.appointmentId), isNull);
    expect(await container.read(appointmentServicesProvider.future), isEmpty);
  });

  test(
    'rejects duplicate IDs and combines search with gender and date filters',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final service = container.read(appointmentServicesProvider.notifier);
      final appointmentDate = DateTime(2040, 5, 10);
      final matching = _appointment(
        id: 'appointment-1',
        name: 'Aung Aung',
        date: DateTime(2040, 5, 10, 9),
      );
      final otherGender = _appointment(
        id: 'appointment-2',
        name: 'Aung Aung',
        gender: Gender.female,
        date: DateTime(2040, 5, 10, 11),
      );
      final otherDate = _appointment(
        id: 'appointment-3',
        name: 'Aung Aung',
        date: DateTime(2040, 5, 11, 9),
      );

      await service.createAppointment(matching);
      await expectLater(
        service.createAppointment(matching),
        throwsA(isA<AppointmentException>()),
      );
      await service.createAppointment(otherGender);
      await service.createAppointment(otherDate);

      final results = service.queryAppointments(
        await container.read(appointmentServicesProvider.future),
        query: 'rakhine',
        gender: Gender.male,
        appointmentDate: appointmentDate,
      );
      expect(results.map((appointment) => appointment.appointmentId), [
        matching.appointmentId,
      ]);
    },
  );

  test('returns filtered appointments in chronological order', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final service = container.read(appointmentServicesProvider.notifier);
    final later = _appointment(
      id: 'appointment-2',
      name: 'Later',
      date: DateTime(2040, 5, 11),
    );
    final earlier = _appointment(
      id: 'appointment-1',
      name: 'Earlier',
      date: DateTime(2040, 5, 10),
    );

    expect(service.queryAppointments([later, earlier]), [earlier, later]);
  });
}

Appointment _appointment({
  required String id,
  required String name,
  Gender gender = Gender.male,
  required DateTime date,
}) {
  return Appointment(
    appointmentId: id,
    customerName: name,
    customerPhone: '+959405999313',
    customerGender: gender,
    customerAvator: null,
    customerDOB: null,
    appointmentDate: date,
    address: 'Ann, Rakhine',
  );
}
