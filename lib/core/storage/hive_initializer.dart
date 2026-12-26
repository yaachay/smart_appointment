import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';

import 'gender_adapter.dart';
import 'hive_boxes.dart';

abstract final class HiveInitializer {
  static Future<void>? _initialization;

  static Future<void> initialize() => _initialization ??= _initializeHive();

  static Future<void> _initializeHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(GenderAdapter());
    Hive.registerAdapter(AppointmentAdapter());
    await Future.wait([Hive.openBox<dynamic>(HiveBoxes.appointments)]);
  }
}
