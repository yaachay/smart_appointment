import 'package:flutter/material.dart';
import 'package:smart_appointment/core/core.dart';

extension NumExtension on num {
  Widget get vGap => SizedBox(height: toDouble());
  Widget get hGap => SizedBox(width: toDouble());
  Widget get sGap => SizedBox(width: toDouble(), height: toDouble());

  WeekDay get toWeekday {
    switch (this) {
      case 0:
        return WeekDay.sunday;
      case 1:
        return WeekDay.monday;
      case 2:
        return WeekDay.tuesday;
      case 3:
        return WeekDay.wednesday;
      case 4:
        return WeekDay.thursday;
      case 5:
        return WeekDay.friday;
      case 6:
        return WeekDay.saturday;
      default:
        return WeekDay.sunday;
    }
  }

  Month get toMonth {
    switch (this) {
      case 1:
        return Month.january;
      case 2:
        return Month.february;
      case 3:
        return Month.march;
      case 4:
        return Month.april;
      case 5:
        return Month.may;
      case 6:
        return Month.june;
      case 7:
        return Month.july;
      case 8:
        return Month.august;
      case 9:
        return Month.september;
      case 10:
        return Month.october;
      case 11:
        return Month.november;
      case 12:
        return Month.december;
      default:
        return Month.january;
    }
  }
}
