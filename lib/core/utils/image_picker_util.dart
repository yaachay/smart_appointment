import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

Future<void> showImagePicker({
  required BuildContext context,
  required AsyncValueChanged<File> onChanged,
}) async {
  final picker = ImagePicker();

  await showCustomSheet(
    context: context,
    title: 'pickImage'.tr(),
    centerTitle: true,
    child: SizedBox(
      child: SeparatedRow(
        mainAxisAlignment: MainAxisAlignment.center,
        padding: const EdgeInsets.fromLTRB(0, 5, 0, 10),
        separatorBuilder: () => 15.hGap,
        children: <Widget>[
          Expanded(
            child: _button(
              context,
              icon: CupertinoIcons.camera_fill,
              title: 'camera'.tr(),
              iconColor: AppColors.primary,
              onTap: () async {
                Navigator.of(context).pop();
                final picked = await picker.pickImage(
                  source: ImageSource.camera,
                );
                if (picked != null) {
                  final file = File(picked.path);
                  await onChanged(file);
                }
              },
            ),
          ),
          Expanded(
            child: _button(
              context,
              icon: CupertinoIcons.photo,
              title: 'gallery'.tr(),
              iconColor: AppColors.primary,
              onTap: () async {
                Navigator.of(context).pop();
                final picked = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (picked != null) {
                  final file = File(picked.path);
                  await onChanged(file);
                }
              },
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _button(
  BuildContext context, {
  required IconData icon,
  required String title,
  double size = 32,
  Color? iconColor,
  VoidCallback? onTap,
}) {
  return CupertinoBtn(
    onPressed: onTap,
    child: Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.textSecondaryColor),
        borderRadius: BorderRadius.circular(5),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          10.vGap,
          Container(
            height: 40,
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: size,
              color: iconColor ?? AppColors.textSecondaryColor,
            ),
          ),
          5.vGap,
          Text(
            title,
            style: AppStyles.bodyMedium
                .textColor(AppColors.textSecondaryColor)
                .lineHeight(1.2),
          ),
          5.vGap,
        ],
      ),
    ),
  );
}
