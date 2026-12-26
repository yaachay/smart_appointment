// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Appointment {

@HiveField(0)@JsonKey(name: 'appointmentId') String get appointmentId;@HiveField(1)@JsonKey(name: 'customerName') String get customerName;@HiveField(2)@JsonKey(name: 'customerPhone') String get customerPhone;@HiveField(3)@JsonKey(name: 'customerGender') Gender get customerGender;@HiveField(4)@JsonKey(name: 'customerAvator') String? get customerAvator;@HiveField(5)@JsonKey(name: 'customerDOB') DateTime? get customerDOB;@HiveField(6)@JsonKey(name: 'appointmentDate') DateTime get appointmentDate;@HiveField(7)@JsonKey(name: 'address') String get address;@HiveField(8)@JsonKey(name: 'createdAt') DateTime? get createdAt;@HiveField(9)@JsonKey(name: 'updatedAt') DateTime? get updatedAt;
/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentCopyWith<Appointment> get copyWith => _$AppointmentCopyWithImpl<Appointment>(this as Appointment, _$identity);

  /// Serializes this Appointment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Appointment&&(identical(other.appointmentId, appointmentId) || other.appointmentId == appointmentId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.customerGender, customerGender) || other.customerGender == customerGender)&&(identical(other.customerAvator, customerAvator) || other.customerAvator == customerAvator)&&(identical(other.customerDOB, customerDOB) || other.customerDOB == customerDOB)&&(identical(other.appointmentDate, appointmentDate) || other.appointmentDate == appointmentDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,appointmentId,customerName,customerPhone,customerGender,customerAvator,customerDOB,appointmentDate,address,createdAt,updatedAt);

@override
String toString() {
  return 'Appointment(appointmentId: $appointmentId, customerName: $customerName, customerPhone: $customerPhone, customerGender: $customerGender, customerAvator: $customerAvator, customerDOB: $customerDOB, appointmentDate: $appointmentDate, address: $address, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AppointmentCopyWith<$Res>  {
  factory $AppointmentCopyWith(Appointment value, $Res Function(Appointment) _then) = _$AppointmentCopyWithImpl;
@useResult
$Res call({
@HiveField(0)@JsonKey(name: 'appointmentId') String appointmentId,@HiveField(1)@JsonKey(name: 'customerName') String customerName,@HiveField(2)@JsonKey(name: 'customerPhone') String customerPhone,@HiveField(3)@JsonKey(name: 'customerGender') Gender customerGender,@HiveField(4)@JsonKey(name: 'customerAvator') String? customerAvator,@HiveField(5)@JsonKey(name: 'customerDOB') DateTime? customerDOB,@HiveField(6)@JsonKey(name: 'appointmentDate') DateTime appointmentDate,@HiveField(7)@JsonKey(name: 'address') String address,@HiveField(8)@JsonKey(name: 'createdAt') DateTime? createdAt,@HiveField(9)@JsonKey(name: 'updatedAt') DateTime? updatedAt
});




}
/// @nodoc
class _$AppointmentCopyWithImpl<$Res>
    implements $AppointmentCopyWith<$Res> {
  _$AppointmentCopyWithImpl(this._self, this._then);

  final Appointment _self;
  final $Res Function(Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appointmentId = null,Object? customerName = null,Object? customerPhone = null,Object? customerGender = null,Object? customerAvator = freezed,Object? customerDOB = freezed,Object? appointmentDate = null,Object? address = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
appointmentId: null == appointmentId ? _self.appointmentId : appointmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerGender: null == customerGender ? _self.customerGender : customerGender // ignore: cast_nullable_to_non_nullable
as Gender,customerAvator: freezed == customerAvator ? _self.customerAvator : customerAvator // ignore: cast_nullable_to_non_nullable
as String?,customerDOB: freezed == customerDOB ? _self.customerDOB : customerDOB // ignore: cast_nullable_to_non_nullable
as DateTime?,appointmentDate: null == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as DateTime,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Appointment].
extension AppointmentPatterns on Appointment {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Appointment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Appointment value)  $default,){
final _that = this;
switch (_that) {
case _Appointment():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Appointment value)?  $default,){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'appointmentId')  String appointmentId, @HiveField(1)@JsonKey(name: 'customerName')  String customerName, @HiveField(2)@JsonKey(name: 'customerPhone')  String customerPhone, @HiveField(3)@JsonKey(name: 'customerGender')  Gender customerGender, @HiveField(4)@JsonKey(name: 'customerAvator')  String? customerAvator, @HiveField(5)@JsonKey(name: 'customerDOB')  DateTime? customerDOB, @HiveField(6)@JsonKey(name: 'appointmentDate')  DateTime appointmentDate, @HiveField(7)@JsonKey(name: 'address')  String address, @HiveField(8)@JsonKey(name: 'createdAt')  DateTime? createdAt, @HiveField(9)@JsonKey(name: 'updatedAt')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.appointmentId,_that.customerName,_that.customerPhone,_that.customerGender,_that.customerAvator,_that.customerDOB,_that.appointmentDate,_that.address,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'appointmentId')  String appointmentId, @HiveField(1)@JsonKey(name: 'customerName')  String customerName, @HiveField(2)@JsonKey(name: 'customerPhone')  String customerPhone, @HiveField(3)@JsonKey(name: 'customerGender')  Gender customerGender, @HiveField(4)@JsonKey(name: 'customerAvator')  String? customerAvator, @HiveField(5)@JsonKey(name: 'customerDOB')  DateTime? customerDOB, @HiveField(6)@JsonKey(name: 'appointmentDate')  DateTime appointmentDate, @HiveField(7)@JsonKey(name: 'address')  String address, @HiveField(8)@JsonKey(name: 'createdAt')  DateTime? createdAt, @HiveField(9)@JsonKey(name: 'updatedAt')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Appointment():
return $default(_that.appointmentId,_that.customerName,_that.customerPhone,_that.customerGender,_that.customerAvator,_that.customerDOB,_that.appointmentDate,_that.address,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)@JsonKey(name: 'appointmentId')  String appointmentId, @HiveField(1)@JsonKey(name: 'customerName')  String customerName, @HiveField(2)@JsonKey(name: 'customerPhone')  String customerPhone, @HiveField(3)@JsonKey(name: 'customerGender')  Gender customerGender, @HiveField(4)@JsonKey(name: 'customerAvator')  String? customerAvator, @HiveField(5)@JsonKey(name: 'customerDOB')  DateTime? customerDOB, @HiveField(6)@JsonKey(name: 'appointmentDate')  DateTime appointmentDate, @HiveField(7)@JsonKey(name: 'address')  String address, @HiveField(8)@JsonKey(name: 'createdAt')  DateTime? createdAt, @HiveField(9)@JsonKey(name: 'updatedAt')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.appointmentId,_that.customerName,_that.customerPhone,_that.customerGender,_that.customerAvator,_that.customerDOB,_that.appointmentDate,_that.address,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Appointment implements Appointment {
  const _Appointment({@HiveField(0)@JsonKey(name: 'appointmentId') required this.appointmentId, @HiveField(1)@JsonKey(name: 'customerName') required this.customerName, @HiveField(2)@JsonKey(name: 'customerPhone') required this.customerPhone, @HiveField(3)@JsonKey(name: 'customerGender') required this.customerGender, @HiveField(4)@JsonKey(name: 'customerAvator') required this.customerAvator, @HiveField(5)@JsonKey(name: 'customerDOB') required this.customerDOB, @HiveField(6)@JsonKey(name: 'appointmentDate') required this.appointmentDate, @HiveField(7)@JsonKey(name: 'address') required this.address, @HiveField(8)@JsonKey(name: 'createdAt') this.createdAt, @HiveField(9)@JsonKey(name: 'updatedAt') this.updatedAt});
  factory _Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);

@override@HiveField(0)@JsonKey(name: 'appointmentId') final  String appointmentId;
@override@HiveField(1)@JsonKey(name: 'customerName') final  String customerName;
@override@HiveField(2)@JsonKey(name: 'customerPhone') final  String customerPhone;
@override@HiveField(3)@JsonKey(name: 'customerGender') final  Gender customerGender;
@override@HiveField(4)@JsonKey(name: 'customerAvator') final  String? customerAvator;
@override@HiveField(5)@JsonKey(name: 'customerDOB') final  DateTime? customerDOB;
@override@HiveField(6)@JsonKey(name: 'appointmentDate') final  DateTime appointmentDate;
@override@HiveField(7)@JsonKey(name: 'address') final  String address;
@override@HiveField(8)@JsonKey(name: 'createdAt') final  DateTime? createdAt;
@override@HiveField(9)@JsonKey(name: 'updatedAt') final  DateTime? updatedAt;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentCopyWith<_Appointment> get copyWith => __$AppointmentCopyWithImpl<_Appointment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Appointment&&(identical(other.appointmentId, appointmentId) || other.appointmentId == appointmentId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.customerGender, customerGender) || other.customerGender == customerGender)&&(identical(other.customerAvator, customerAvator) || other.customerAvator == customerAvator)&&(identical(other.customerDOB, customerDOB) || other.customerDOB == customerDOB)&&(identical(other.appointmentDate, appointmentDate) || other.appointmentDate == appointmentDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,appointmentId,customerName,customerPhone,customerGender,customerAvator,customerDOB,appointmentDate,address,createdAt,updatedAt);

@override
String toString() {
  return 'Appointment(appointmentId: $appointmentId, customerName: $customerName, customerPhone: $customerPhone, customerGender: $customerGender, customerAvator: $customerAvator, customerDOB: $customerDOB, appointmentDate: $appointmentDate, address: $address, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AppointmentCopyWith<$Res> implements $AppointmentCopyWith<$Res> {
  factory _$AppointmentCopyWith(_Appointment value, $Res Function(_Appointment) _then) = __$AppointmentCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0)@JsonKey(name: 'appointmentId') String appointmentId,@HiveField(1)@JsonKey(name: 'customerName') String customerName,@HiveField(2)@JsonKey(name: 'customerPhone') String customerPhone,@HiveField(3)@JsonKey(name: 'customerGender') Gender customerGender,@HiveField(4)@JsonKey(name: 'customerAvator') String? customerAvator,@HiveField(5)@JsonKey(name: 'customerDOB') DateTime? customerDOB,@HiveField(6)@JsonKey(name: 'appointmentDate') DateTime appointmentDate,@HiveField(7)@JsonKey(name: 'address') String address,@HiveField(8)@JsonKey(name: 'createdAt') DateTime? createdAt,@HiveField(9)@JsonKey(name: 'updatedAt') DateTime? updatedAt
});




}
/// @nodoc
class __$AppointmentCopyWithImpl<$Res>
    implements _$AppointmentCopyWith<$Res> {
  __$AppointmentCopyWithImpl(this._self, this._then);

  final _Appointment _self;
  final $Res Function(_Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appointmentId = null,Object? customerName = null,Object? customerPhone = null,Object? customerGender = null,Object? customerAvator = freezed,Object? customerDOB = freezed,Object? appointmentDate = null,Object? address = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Appointment(
appointmentId: null == appointmentId ? _self.appointmentId : appointmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerGender: null == customerGender ? _self.customerGender : customerGender // ignore: cast_nullable_to_non_nullable
as Gender,customerAvator: freezed == customerAvator ? _self.customerAvator : customerAvator // ignore: cast_nullable_to_non_nullable
as String?,customerDOB: freezed == customerDOB ? _self.customerDOB : customerDOB // ignore: cast_nullable_to_non_nullable
as DateTime?,appointmentDate: null == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as DateTime,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
