import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female;

  bool get isMale => this == male;
  bool get isFemale => this == female;

  @override
  String toString() {
    switch (this) {
      case male:
        return 'male'.tr();
      case female:
        return 'female'.tr();
    }
  }

  String get toStr {
    switch (this) {
      case male:
        return 'maleShort'.tr();
      case female:
        return 'femaleShort'.tr();
    }
  }

  IconData get icon {
    switch (this) {
      case male:
        return Icons.male;
      case female:
        return Icons.female;
    }
  }
}
