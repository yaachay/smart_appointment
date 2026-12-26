import 'package:easy_localization/easy_localization.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

enum Month {
  @JsonValue('january')
  january,
  @JsonValue('february')
  february,
  @JsonValue('march')
  march,
  @JsonValue('april')
  april,
  @JsonValue('may')
  may,
  @JsonValue('june')
  june,
  @JsonValue('july')
  july,
  @JsonValue('august')
  august,
  @JsonValue('september')
  september,
  @JsonValue('october')
  october,
  @JsonValue('november')
  november,
  @JsonValue('december')
  december;

  bool get isJan => this == january;
  bool get isFeb => this == february;
  bool get isMar => this == march;
  bool get isApr => this == april;
  bool get isJun => this == june;
  bool get isJul => this == july;
  bool get isAug => this == august;
  bool get isSep => this == september;
  bool get isOct => this == october;
  bool get isNov => this == november;
  bool get isDec => this == december;

  @override
  String toString() {
    switch (this) {
      case january:
        return 'january'.tr();
      case february:
        return 'february'.tr();
      case march:
        return 'march'.tr();
      case april:
        return 'april'.tr();
      case may:
        return 'may'.tr();
      case june:
        return 'june'.tr();
      case july:
        return 'july'.tr();
      case august:
        return 'august'.tr();
      case september:
        return 'september'.tr();
      case october:
        return 'october'.tr();
      case november:
        return 'november'.tr();
      case december:
        return 'december'.tr();
    }
  }

  String get toStr {
    switch (this) {
      case january:
        return 'jan'.tr();
      case february:
        return 'feb'.tr();
      case march:
        return 'mar'.tr();
      case april:
        return 'apr'.tr();
      case may:
        return 'mayShort'.tr();
      case june:
        return 'jun'.tr();
      case july:
        return 'jul'.tr();
      case august:
        return 'aug'.tr();
      case september:
        return 'sep'.tr();
      case october:
        return 'oct'.tr();
      case november:
        return 'nov'.tr();
      case december:
        return 'dec'.tr();
    }
  }
}
