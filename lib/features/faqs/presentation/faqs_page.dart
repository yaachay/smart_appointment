import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/faqs/domain/models/models.dart';
import 'package:smart_appointment/features/faqs/presentation/widgets/widgets.dart';

class FAQsPage extends HookConsumerWidget {
  const FAQsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = <FAQ>[
      FAQ(
        icon: Icons.event_available_outlined,
        question: 'faqCreateAppointmentQuestion'.tr(),
        answer: 'faqCreateAppointmentAnswer'.tr(),
      ),
      FAQ(
        icon: Icons.person_outline_rounded,
        question: 'faqRequiredDetailsQuestion'.tr(),
        answer: 'faqRequiredDetailsAnswer'.tr(),
      ),
      FAQ(
        icon: Icons.cake_outlined,
        question: 'faqDateOfBirthQuestion'.tr(),
        answer: 'faqDateOfBirthAnswer'.tr(),
      ),
      FAQ(
        icon: Icons.forum_outlined,
        question: 'faqFeedbackQuestion'.tr(),
        answer: 'faqFeedbackAnswer'.tr(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('faqs'.tr())),
      body: SingleChildScrollView(
        child: SeparatedColumn(
          separatorBuilder: () => 5.vGap,
          padding: AppStyles.pagePadding,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('faqTitle'.tr(), style: AppStyles.headlineSmall),
            Text(
              'faqDescription'.tr(),
              style: AppStyles.bodyMedium.copyWith(
                color: AppColors.textSecondaryColor,
              ),
            ),
            24.vGap,
            ...questions.map(FAQItem.new),
          ],
        ),
      ),
    );
  }
}
