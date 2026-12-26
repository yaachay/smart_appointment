import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class ComingSoon extends StatelessWidget {
  const ComingSoon({
    super.key,
    this.title,
    this.description,
    this.icon = Icons.rocket_launch_rounded,
    this.accentColor,
  });

  final String? title;
  final String? description;
  final IconData icon;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    return SeparatedColumn(
      separatorBuilder: () => 10.vGap,
      padding: AppStyles.pagePadding,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 34, color: AppColors.primary),
          ),
        ),
        15.vGap,
        Text(
          title ?? 'comingSoonTitle'.tr(),
          textAlign: TextAlign.center,
          style: AppStyles.headlineSmall.copyWith(color: AppColors.primary),
        ),
        Text(
          description ?? 'comingSoonDescription'.tr(),
          textAlign: TextAlign.center,
          style: AppStyles.bodyMedium.copyWith(
            height: 1.5,
            color: AppColors.textSecondaryColor,
          ),
        ),
      ],
    );
  }
}
