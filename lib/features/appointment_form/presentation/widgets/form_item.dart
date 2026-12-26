import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class FormItem extends HookWidget {
  const FormItem({
    required this.title,
    required this.child,
    super.key,
    this.isOptional = false,
  });
  final Widget title;
  final Widget child;
  final bool isOptional;

  @override
  Widget build(BuildContext context) {
    return SeparatedColumn(
      separatorBuilder: () => 5.vGap,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: title),
            if (isOptional) ...[
              Text(
                'optional'.tr(),
                style: AppStyles.bodySmall.copyWith(
                  color: AppColors.textSecondaryColor,
                ),
              ),
            ],
          ],
        ),
        child,
      ],
    );
  }
}
