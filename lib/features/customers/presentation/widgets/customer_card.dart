import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/domain/models/appointment.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard(this.data, {super.key, this.onPressed});
  final Appointment data;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final avatar = data.customerAvator;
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
          padding: const EdgeInsets.all(14),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CupertinoBtn(
              onPressed: avatar != null
                  ? () => showCustomImageView(
                      context,
                      images: [avatar],
                      heroTag: 'avatar${data.appointmentId}',
                    )
                  : null,
              disabledColor: Colors.transparent,
              child: Hero(
                tag: 'avatar${data.appointmentId}',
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
                          data.customerGender.icon,
                          size: 32,
                          color: AppColors.primary,
                        ),
                      ),
              ),
            ),
            Expanded(
              child: SeparatedColumn(
                separatorBuilder: () => 7.vGap,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.customerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.titleSmall,
                  ),
                  _CustomerDetail(
                    icon: Icons.phone_outlined,
                    text: data.customerPhone,
                  ),
                  _CustomerDetail(
                    icon: Icons.location_on_outlined,
                    text: data.address,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(AppStyles.radiusSm),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      child: _CustomerDetail(
                        icon: Icons.calendar_today_outlined,
                        text: data.appointmentDate.appointmentFormat,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              tooltip: 'callCustomer'.tr(),
              onPressed: () async {
                await OpenUrlService.phone(context, data.customerPhone);
              },
              icon: const Icon(Icons.call_rounded),
              style: IconButton.styleFrom(
                foregroundColor: AppColors.primary,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomerDetail extends StatelessWidget {
  const _CustomerDetail({required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final detailColor = color ?? AppColors.textSecondaryColor;
    return Row(
      children: [
        Icon(icon, size: 15, color: detailColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.labelMedium.copyWith(color: detailColor),
          ),
        ),
      ],
    );
  }
}
