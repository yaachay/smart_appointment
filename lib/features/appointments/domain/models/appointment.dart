// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:smart_appointment/core/core.dart';

part 'appointment.freezed.dart';
part 'appointment.g.dart';

// Single
Appointment appointmentFromJson(String str) =>
    Appointment.fromJson(str2Map(str));

String appointmentToJson(Appointment data) => map2Str(data);

// List
List<Appointment> appointmentsFromJson(String str) =>
    List<Appointment>.from(str2MapList(str).map(Appointment.fromJson));

String appointmentsToJson(List<Appointment> data) => mapList2Str(data);

@Freezed(copyWith: true)
@HiveType(typeId: HiveTypeIds.appointment)
abstract class Appointment with _$Appointment {
  const factory Appointment({
    @HiveField(0) @JsonKey(name: 'appointmentId') required String appointmentId,
    @HiveField(1) @JsonKey(name: 'customerName') required String customerName,
    @HiveField(2) @JsonKey(name: 'customerPhone') required String customerPhone,
    @HiveField(3)
    @JsonKey(name: 'customerGender')
    required Gender customerGender,
    @HiveField(4)
    @JsonKey(name: 'customerAvator')
    required String? customerAvator,
    @HiveField(5) @JsonKey(name: 'customerDOB') required DateTime? customerDOB,
    @HiveField(6)
    @JsonKey(name: 'appointmentDate')
    required DateTime appointmentDate,
    @HiveField(7) @JsonKey(name: 'address') required String address,
    @HiveField(8) @JsonKey(name: 'createdAt') DateTime? createdAt,
    @HiveField(9) @JsonKey(name: 'updatedAt') DateTime? updatedAt,
  }) = _Appointment;

  factory Appointment.fromJson(Map<String, dynamic> json) =>
      _$AppointmentFromJson(json);
}
