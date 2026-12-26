import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/faqs/domain/models/models.dart';

class FAQItem extends StatelessWidget {
  const FAQItem(this.data, {super.key});
  final FAQ data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CustomExpansionTile(
        borderRadius: AppStyles.borderRadiusLg,
        titleWidget: SeparatedRow(
          separatorBuilder: () => 12.hGap,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: AppStyles.borderRadiusMd,
              ),
              child: Icon(data.icon, color: AppColors.primary, size: 21),
            ),
            Expanded(child: Text(data.question)),
          ],
        ),
        child: Text(
          data.answer,
          style: AppStyles.bodyMedium.copyWith(
            color: AppColors.textSecondaryColor,
          ),
        ),
      ),
    );
  }
}
