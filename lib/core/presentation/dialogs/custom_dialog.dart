import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/extensions/num_extension.dart';

Future<T?> showCustomDialog<T>({
  required BuildContext context,
  String? title,
  Widget? child,
  bool centerTitle = false,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) =>
        CustomDialog(title: title, centerTitle: centerTitle, child: child),
  );
}

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    this.title,
    this.child,
    this.centerTitle = true,
  });

  final String? title;
  final Widget? child;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppStyles.radiusLg),
      ),
      child: SeparatedColumn(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
        separatorBuilder: () => 16.vGap,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Text(
              title!,
              textAlign: centerTitle ? TextAlign.center : TextAlign.start,
              style: AppStyles.titleMedium.copyWith(
                color: AppColors.textPrimaryColor,
              ),
            ),
          ?child,
        ],
      ),
    );
  }
}
