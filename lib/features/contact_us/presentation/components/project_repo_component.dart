import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class ProjectRepoComponent extends HookWidget {
  const ProjectRepoComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppStyles.borderRadiusLg),
      child: Padding(
        padding: AppStyles.cardPadding,
        child: SeparatedColumn(
          separatorBuilder: () => 16.vGap,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SeparatedRow(
              separatorBuilder: () => 14.hGap,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: AppStyles.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.code_rounded,
                    color: AppColors.primary,
                  ),
                ),
                Expanded(
                  child: Text(
                    'contactRepositoryTitle'.tr(),
                    style: AppStyles.titleMedium,
                  ),
                ),
              ],
            ),
            Text(
              'contactRepositoryDescription'.tr(),
              style: AppStyles.bodyMedium.copyWith(
                color: AppColors.textSecondaryColor,
              ),
            ),
            InkWell(
              onTap: () =>
                  OpenUrlService.url(context, AppConstants.githubRepository),
              child: SelectableText(
                AppConstants.githubRepository,
                style: AppStyles.bodyMedium.copyWith(color: AppColors.primary),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => copy2Clipboard(
                  context,
                  content: AppConstants.githubRepository,
                ),
                icon: const Icon(Icons.copy_rounded),
                label: Text('copyRepositoryLink'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
