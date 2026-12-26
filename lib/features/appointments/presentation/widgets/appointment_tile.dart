import 'dart:io';

import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';

class AppointmentTile extends HookWidget {
  const AppointmentTile({
    super.key,
    required this.appointment,
    required this.onPressed,
  });

  final Appointment appointment;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final avatar = appointment.customerAvator;
    final avatarFile = avatar != null ? File(avatar) : null;

    return CupertinoBtn(
      onPressed: onPressed,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusLg),
          side: BorderSide(
            color: AppColors.dividerColor.withValues(alpha: 0.6),
          ),
        ),
        child: SeparatedRow(
          separatorBuilder: () => 12.hGap,
          padding: const EdgeInsets.all(10),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CupertinoBtn(
              onPressed: avatar != null
                  ? () => showCustomImageView(
                      context,
                      images: [avatar],
                      heroTag: 'avatar${appointment.appointmentId}',
                    )
                  : null,
              disabledColor: Colors.transparent,
              child: Hero(
                tag: 'avatar${appointment.appointmentId}',
                child: avatarFile != null
                    ? ClipRRect(
                        borderRadius: AppStyles.borderRadiusMd,
                        child: Image.file(
                          avatarFile,
                          width: 58,
                          height: 58,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: AppStyles.borderRadiusMd,
                        ),
                        child: Icon(
                          appointment.customerGender.icon,
                          size: 32,
                          color: AppColors.primary,
                        ),
                      ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appointment.customerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.titleSmall,
                  ),
                  Text(
                    appointment.customerPhone,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.titleSmall.regular.textColor(
                      AppColors.textSecondaryColor,
                    ),
                  ),
                  Text(
                    appointment.appointmentDate.appointmentFormat,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.titleSmall.regular.textColor(
                      AppColors.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 24, color: AppColors.textHintColor),
          ],
        ),
      ),
    );
  }
}
