import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/home/domain/models/models.dart';
import 'package:smart_appointment/features/home/presentation/widgets/widgets.dart';

class HomePage extends StatefulHookConsumerWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final homeMenus = <HomeMenu>[
      HomeMenu(
        icon: Icons.event_note_outlined,
        label: 'appointments'.tr(),
        color: AppColors.primary,
        onPressed: () => context.push(RouteNames.appointmentsName),
      ),
      HomeMenu(
        icon: Icons.people_alt_outlined,
        label: 'customers'.tr(),
        color: AppColors.success,
        onPressed: () => context.push(RouteNames.customersName),
      ),
      HomeMenu(
        icon: Icons.info_outline_rounded,
        label: 'aboutUs'.tr(),
        color: Colors.teal,
        onPressed: () => context.push(RouteNames.aboutUsName),
      ),
      HomeMenu(
        icon: Icons.contact_support_outlined,
        label: 'contactUs'.tr(),
        color: AppColors.secondary,
        onPressed: () => context.push(RouteNames.contactUsName),
      ),
      HomeMenu(
        icon: Icons.quiz_outlined,
        label: 'faqs'.tr(),
        color: Colors.deepPurple,
        onPressed: () => context.push(RouteNames.faqsName),
      ),
      HomeMenu(
        icon: Icons.notifications_none_rounded,
        label: 'notifications'.tr(),
        color: Colors.orange,
        onPressed: () => context.push(RouteNames.notificationsName),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('appName'.tr()),
        actions: [
          IconButton(
            tooltip: 'settings'.tr(),
            onPressed: () => context.push(RouteNames.settingsName),
            icon: SvgPicture.asset(
              AppConstants.settingsSvg,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                AppColors.textPrimaryColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.7,
        ),
        itemCount: homeMenus.length,
        padding: const EdgeInsets.all(20),
        itemBuilder: (context, index) => MenuBtn(homeMenus[index]),
      ),
    );
  }
}
