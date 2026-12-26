import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/about_us/presentation/components/components.dart';
import 'package:smart_appointment/features/about_us/presentation/widgets/widgets.dart';

class AboutUsPage extends HookConsumerWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('aboutUs'.tr())),
      body: SingleChildScrollView(
        child: SeparatedColumn(
          separatorBuilder: () => 12.vGap,
          padding: AppStyles.pagePadding,
          children: [
            const AppInfoComponent(),
            12.vGap,
            AboutFeatureCard(
              icon: Icons.calendar_month_rounded,
              title: 'aboutFeatureSchedule'.tr(),
              description: 'aboutFeatureScheduleDescription'.tr(),
            ),
            AboutFeatureCard(
              icon: Icons.people_alt_outlined,
              title: 'aboutFeatureCustomers'.tr(),
              description: 'aboutFeatureCustomersDescription'.tr(),
            ),
            AboutFeatureCard(
              icon: Icons.tune_rounded,
              title: 'aboutFeaturePersonalization'.tr(),
              description: 'aboutFeaturePersonalizationDescription'.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
