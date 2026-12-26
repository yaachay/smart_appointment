// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AppointmentAdapter extends TypeAdapter<Appointment> {
  @override
  final typeId = 0;

  @override
  Appointment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Appointment(
      appointmentId: fields[0] as String,
      customerName: fields[1] as String,
      customerPhone: fields[2] as String,
      customerGender: fields[3] as Gender,
      customerAvator: fields[4] as String?,
      customerDOB: fields[5] as DateTime?,
      appointmentDate: fields[6] as DateTime,
      address: fields[7] as String,
      createdAt: fields[8] as DateTime?,
      updatedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Appointment obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.appointmentId)
      ..writeByte(1)
      ..write(obj.customerName)
      ..writeByte(2)
      ..write(obj.customerPhone)
      ..writeByte(3)
      ..write(obj.customerGender)
      ..writeByte(4)
      ..write(obj.customerAvator)
      ..writeByte(5)
      ..write(obj.customerDOB)
      ..writeByte(6)
      ..write(obj.appointmentDate)
      ..writeByte(7)
      ..write(obj.address)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppointmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Appointment _$AppointmentFromJson(Map<String, dynamic> json) => _Appointment(
  appointmentId: json['appointmentId'] as String,
  customerName: json['customerName'] as String,
  customerPhone: json['customerPhone'] as String,
  customerGender: $enumDecode(_$GenderEnumMap, json['customerGender']),
  customerAvator: json['customerAvator'] as String?,
  customerDOB: json['customerDOB'] == null
      ? null
      : DateTime.parse(json['customerDOB'] as String),
  appointmentDate: DateTime.parse(json['appointmentDate'] as String),
  address: json['address'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$AppointmentToJson(_Appointment instance) =>
    <String, dynamic>{
      'appointmentId': instance.appointmentId,
      'customerName': instance.customerName,
      'customerPhone': instance.customerPhone,
      'customerGender': _$GenderEnumMap[instance.customerGender]!,
      'customerAvator': instance.customerAvator,
      'customerDOB': instance.customerDOB?.toIso8601String(),
      'appointmentDate': instance.appointmentDate.toIso8601String(),
      'address': instance.address,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};
