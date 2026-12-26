import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class CalendarData {
  CalendarData(this.date, {this.appointmentCount = 0});
  final DateTime date;
  final int appointmentCount;
}

class CustomCalendar extends HookWidget {
  const CustomCalendar({
    super.key,
    this.initialDate,
    this.dataList = const [],
    this.sunDayFirst = true,
    this.offWeekDays = const [WeekDay.sunday],
    this.infoWeekDays = const [WeekDay.saturday],
    this.offDayColor = Colors.red,
    this.countCircleColor = AppColors.primary,
    this.infoDayColor = const Color(0xFF8A95A3),
    this.offDayTitleColor = Colors.white,
    this.infoDayTitleColor = Colors.white,
    this.countColor = Colors.white,
    this.showDaysOfOtherMonths = true,
    this.onDatePressed,
    this.onMonthChanged,
  });

  final DateTime? initialDate;
  final List<CalendarData> dataList;
  final bool sunDayFirst;
  final List<WeekDay> offWeekDays;
  final List<WeekDay> infoWeekDays;
  final Color offDayColor;
  final Color infoDayColor;
  final Color countCircleColor;
  final Color offDayTitleColor;
  final Color infoDayTitleColor;
  final Color countColor;
  final bool showDaysOfOtherMonths;
  final ValueChanged<DateTime>? onDatePressed;
  final ValueChanged<DateTime>? onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final currentDate = useState<DateTime>(initialDate ?? DateTime.now());

    void previousMonth() {
      currentDate.value = DateTime(
        currentDate.value.year,
        currentDate.value.month - 1,
      );
      onMonthChanged?.call(currentDate.value);
    }

    void nextMonth() {
      currentDate.value = DateTime(
        currentDate.value.year,
        currentDate.value.month + 1,
      );
      onMonthChanged?.call(currentDate.value);
    }

    List<DateTime?> getDays() {
      final firstDay = DateTime(
        currentDate.value.year,
        currentDate.value.month,
        1,
      );

      final lastDay = DateTime(
        currentDate.value.year,
        currentDate.value.month + 1,
        0,
      );

      final days = <DateTime?>[];
      var emptyDays = 0;
      if (sunDayFirst) {
        // Sunday first
        emptyDays = firstDay.weekday % 7;
      } else {
        // Monday first
        emptyDays = firstDay.weekday - 1;
      }

      if (showDaysOfOtherMonths) {
        final previousMonth = DateTime(
          currentDate.value.year,
          currentDate.value.month,
          0,
        );
        for (var i = emptyDays; i > 0; i--) {
          days.add(
            DateTime(
              previousMonth.year,
              previousMonth.month,
              previousMonth.day - i + 1,
            ),
          );
        }
      } else {
        for (var i = 0; i < emptyDays; i++) {
          days.add(null);
        }
      }

      // remove empty cell when the all days of a week is null
      if (days.length >= 7 && days[6] == null) {
        for (var i = 0; i < 6; i++) {
          days.removeAt(0);
        }
      }

      for (var i = 1; i <= lastDay.day; i++) {
        days.add(DateTime(currentDate.value.year, currentDate.value.month, i));
      }

      // Fill remaining cells
      var nextMonthDay = 1;
      while (days.length % 7 != 0) {
        days.add(
          showDaysOfOtherMonths
              ? DateTime(
                  currentDate.value.year,
                  currentDate.value.month + 1,
                  nextMonthDay++,
                )
              : null,
        );
      }

      return days;
    }

    final days = useState<List<DateTime?>>(getDays());

    bool isToday(DateTime date) {
      final now = DateTime.now();

      return now.year == date.year &&
          now.month == date.month &&
          now.day == date.day;
    }

    bool isOffDay(DateTime date) =>
        offWeekDays.contains(date.weekday.toWeekday);
    bool isInfoDay(DateTime date) =>
        infoWeekDays.contains(date.weekday.toWeekday);

    bool isOffWeekDay(WeekDay day) => offWeekDays.contains(day);
    bool isInfoWeekDay(WeekDay day) => infoWeekDays.contains(day);

    bool isSameDate(DateTime a, DateTime b) =>
        a.year == b.year && a.month == b.month && a.day == b.day;

    useEffect(() {
      days.value = getDays();
      return null;
    }, [currentDate.value, sunDayFirst, showDaysOfOtherMonths]);

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      color: AppColors.cardColor,
      child: Column(
        children: [
          // Header
          SizedBox(
            height: 35,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CupertinoBtn(
                  onPressed: previousMonth,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.textHintColor.withAlpha(
                        ((255 * 0.07).toInt()),
                      ),
                    ),
                    child: Icon(Icons.chevron_left, color: AppColors.iconColor),
                  ),
                ),
                CupertinoBtn(
                  onPressed: () {
                    currentDate.value = DateTime.now();
                  },
                  child: Text(
                    '${currentDate.value.month.toMonth} ${currentDate.value.year}'
                        .toUpperCase(),
                    style: AppStyles.titleMedium,
                  ),
                ),

                CupertinoBtn(
                  onPressed: nextMonth,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.textHintColor.withAlpha(
                        ((255 * 0.07).toInt()),
                      ),
                    ),
                    child: Icon(
                      Icons.chevron_right,
                      color: AppColors.iconColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Week days
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: WeekDay.values.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (_, index) {
              final weekday = sunDayFirst
                  ? WeekDay.values[index]
                  : WeekDay.values[(index + 1) % 7];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppStyles.radiusXs),
                  color: isOffWeekDay(weekday)
                      ? offDayColor
                      : isInfoWeekDay(weekday)
                      ? infoDayColor
                      : AppColors.cardColor,
                ),
                alignment: Alignment.center,
                child: Text(
                  weekday.toStr.toUpperCase(),
                  style: AppStyles.bodyMedium.bold.textColor(
                    isOffWeekDay(weekday)
                        ? offDayTitleColor
                        : isInfoWeekDay(weekday)
                        ? infoDayTitleColor
                        : AppColors.textPrimaryColor,
                  ),
                ),
              );
            },
          ),
          10.vGap,
          // Days
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: days.value.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: .7,
              mainAxisSpacing: 1,
              crossAxisSpacing: 1,
            ),
            itemBuilder: (_, index) {
              final date = days.value[index];

              if (date == null) {
                return const SizedBox.expand();
              }

              final appointmentCount = dataList
                  .where((e) => isSameDate(e.date, date))
                  .firstOrNull
                  ?.appointmentCount;
              final isOtherMonth =
                  date.year != currentDate.value.year ||
                  date.month != currentDate.value.month;

              return CupertinoBtn(
                onPressed: (onDatePressed == null || isOtherMonth)
                    ? null
                    : () => onDatePressed?.call(date),
                child: Opacity(
                  opacity: isOtherMonth ? 0.5 : 1,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppStyles.radiusXs,
                          ),
                          border: Border.all(
                            color: isToday(date)
                                ? AppColors.primary
                                : AppColors.backgroundColor,
                            strokeAlign: BorderSide.strokeAlignCenter,
                          ),
                          color: isOffDay(date)
                              ? offDayColor.withAlpha((255 * 0.05).toInt())
                              : isInfoDay(date)
                              ? infoDayColor.withAlpha((255 * 0.05).toInt())
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${date.day}',
                          style: AppStyles.bodyMedium.textColor(
                            isOffDay(date)
                                ? offDayColor
                                : isInfoDay(date)
                                ? infoDayColor
                                : AppColors.textPrimaryColor,
                          ),
                        ),
                      ),
                      if (appointmentCount != null)
                        Positioned(
                          top: 5,
                          right: 5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppStyles.radiusXs,
                              ),
                              color: countCircleColor,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              appointmentCount.toString(),
                              style: AppStyles.bodySmall.semiBold.textColor(
                                countColor,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
