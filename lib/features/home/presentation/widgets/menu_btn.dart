import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/home/domain/models/models.dart';

class MenuBtn extends StatelessWidget {
  const MenuBtn(this.menu, {super.key});
  final HomeMenu menu;

  @override
  Widget build(BuildContext context) {
    final borderRadius = AppStyles.borderRadiusLg;

    return CupertinoBtn(
      onPressed: menu.onPressed,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        child: SeparatedColumn(
          separatorBuilder: () => 10.vGap,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            2.vGap,
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: menu.color.withValues(alpha: 0.15),
                borderRadius: AppStyles.borderRadiusMd,
              ),
              child: Icon(menu.icon, size: 24, color: menu.color),
            ),
            SeparatedRow(
              separatorBuilder: () => 2.hGap,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  menu.label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.labelMedium.textColor(
                    AppColors.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
