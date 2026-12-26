import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class ContactInfoComponent extends HookWidget {
  const ContactInfoComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 14),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: AppStyles.borderRadiusXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: AppStyles.borderRadiusMd,
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              color: AppColors.primary,
              size: 28,
            ),
          ),
          20.vGap,
          Text('contactInformation'.tr(), style: AppStyles.headlineSmall),
          8.vGap,
          Text(
            'contactIntro'.tr(),
            style: AppStyles.bodyMedium.copyWith(
              color: AppColors.textHintColor,
            ),
          ),
          8.vGap,
          _contactItem(
            SvgPicture.asset(AppConstants.gmailSvg, width: 22, height: 22),
            AppConstants.authorGmail,
            onPressed: () =>
                OpenUrlService.email(context, AppConstants.authorGmail),
            onLongPressed: () =>
                copy2Clipboard(context, content: AppConstants.authorGmail),
          ),
          _contactItem(
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
              child: const Icon(Icons.phone, size: 15, color: Colors.white),
            ),
            AppConstants.authorPhone,
            onPressed: () =>
                OpenUrlService.phone(context, AppConstants.authorPhone),
            onLongPressed: () =>
                copy2Clipboard(context, content: AppConstants.authorPhone),
          ),
          _contactItem(
            SvgPicture.asset(AppConstants.githubSvg, width: 20, height: 20),
            AppConstants.githubProfile,
            onPressed: () =>
                OpenUrlService.url(context, AppConstants.githubProfile),
            onLongPressed: () =>
                copy2Clipboard(context, content: AppConstants.githubProfile),
          ),
        ],
      ),
    );
  }

  Widget _contactItem(
    Widget icon,
    String label, {
    VoidCallback? onPressed,
    VoidCallback? onLongPressed,
    double space = 10,
  }) {
    return CupertinoBtn(
      onPressed: onPressed,
      onLongPress: onLongPressed,
      child: SeparatedRow(
        separatorBuilder: () => space.hGap,
        children: [
          icon,
          Text(
            label,
            style: AppStyles.bodyMedium.textColor(AppColors.textSecondaryColor),
          ),
        ],
      ),
    );
  }
}
