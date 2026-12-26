import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/contact_us/presentation/components/components.dart';

class ContactUsPage extends HookConsumerWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('contactUs'.tr())),
      body: SingleChildScrollView(
        child: SeparatedColumn(
          separatorBuilder: () => 20.vGap,
          padding: AppStyles.pagePadding,
          children: [
            const ContactInfoComponent(),
            const ProjectRepoComponent(),
          ],
        ),
      ),
    );
  }
}
