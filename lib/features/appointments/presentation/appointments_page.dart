import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class AppointmentsPage extends HookConsumerWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('appointments'.tr())),
      body: SeparatedColumn(
        children: [
          CustomCalendar(
            dataList: [CalendarData(DateTime.now(), appointmentCount: 10)],
            onDatePressed: (date) =>
                context.push(RouteNames.customersName, extra: date),
          ),
        ],
        separatorBuilder: () => 10.vGap,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(RouteNames.appointmentFormName),
        child: const Icon(Icons.add),
      ),
    );
  }
}
