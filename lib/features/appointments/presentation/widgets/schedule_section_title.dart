import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';

class ScheduleSectionTitle extends HookWidget {
  const ScheduleSectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: AppStyles.labelMedium.copyWith(color: AppColors.primary),
      ),
    );
  }
}
