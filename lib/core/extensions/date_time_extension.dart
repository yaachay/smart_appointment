import 'package:easy_localization/easy_localization.dart';

extension DateTimeExtension on DateTime {
  String get format => DateFormat('MMM dd, yyyy').format(this);
  String get appointmentFormat =>
      DateFormat('MMM dd, yyyy  •  hh:mm aa').format(this);

  Map<String, int> get getWeekdays {
    return {
      'Mon': 1,
      'Tue': 2,
      'Wed': 3,
      'Thu': 4,
      'Fri': 5,
      'Sat': 6,
      'Sun': 0,
    };
  }

  String convertIntToDay(int day) {
    return switch (day) {
      0 => 'Sun',
      1 => 'Mon',
      2 => 'Tue',
      3 => 'Wed',
      4 => 'Thu',
      5 => 'Fri',
      6 => 'Sat',
      _ => '-',
    };
  }

  String dayLongFormat(String day) {
    return DateFormat.EEEE().format(
      DateTime.now().copyWith(day: int.parse(day)),
    );
  }

  String dateTimeFormat(DateTime date) {
    return DateFormat('dd MMM yyyy (hh:mma)').format(date);
  }
}
