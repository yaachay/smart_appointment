import 'package:easy_localization/easy_localization.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

enum WeekDay {
  @JsonValue('sunday')
  sunday,
  @JsonValue('monday')
  monday,
  @JsonValue('tuesday')
  tuesday,
  @JsonValue('wednesday')
  wednesday,
  @JsonValue('thursday')
  thursday,
  @JsonValue('friday')
  friday,
  @JsonValue('saturday')
  saturday;

  bool get isSunday => this == sunday;
  bool get isMonday => this == monday;
  bool get isTuesday => this == tuesday;
  bool get isWednesday => this == wednesday;
  bool get isThursday => this == thursday;
  bool get isFriday => this == friday;
  bool get isSaturday => this == saturday;

  @override
  String toString() {
    switch (this) {
      case sunday:
        return 'sunday'.tr();
      case monday:
        return 'monday'.tr();
      case tuesday:
        return 'tuesday'.tr();
      case wednesday:
        return 'wednesday'.tr();
      case thursday:
        return 'thursday'.tr();
      case friday:
        return 'friday'.tr();
      case saturday:
        return 'saturday'.tr();
    }
  }

  String get toStr {
    switch (this) {
      case sunday:
        return 'sun'.tr();
      case monday:
        return 'mon'.tr();
      case tuesday:
        return 'tue'.tr();
      case wednesday:
        return 'wed'.tr();
      case thursday:
        return 'thu'.tr();
      case friday:
        return 'fri'.tr();
      case saturday:
        return 'sat'.tr();
    }
  }
}
