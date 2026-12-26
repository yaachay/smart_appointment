import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart' hide showDatePicker;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointment_form/presentation/widgets/widgets.dart';

class FormComponent extends HookWidget {
  const FormComponent({
    required this.nameController,
    required this.phoneController,
    required this.selectedGender,
    required this.customerAvator,
    required this.customerDOB,
    required this.appointmentDate,
    required this.addressController,
    super.key,
  });
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final ValueNotifier<Gender?> selectedGender;
  final ValueNotifier<String?> customerAvator;
  final ValueNotifier<DateTime?> customerDOB;
  final ValueNotifier<DateTime?> appointmentDate;
  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    final selectedAppointmentDate = appointmentDate.value;
    final localizations = MaterialLocalizations.of(context);
    final appointmentDateLabel = selectedAppointmentDate == null
        ? 'selectAppointmentDate'.tr()
        : '${localizations.formatMediumDate(selectedAppointmentDate)} • '
              '${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(selectedAppointmentDate))}';
    final avatarPath = customerAvator.value;
    final avatarFile = avatarPath == null ? null : File(avatarPath);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Container(
        decoration: BoxDecoration(color: AppColors.cardColor),
        child: SeparatedColumn(
          padding: AppStyles.cardPadding,
          separatorBuilder: () => 25.vGap,
          children: [
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 2.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.photo_camera_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('profilePhoto'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CupertinoBtn(
                onPressed: () async {
                  await showImagePicker(
                    context: context,
                    onChanged: (file) => customerAvator.value = file.path,
                  );
                },
                child: DottedBorder(
                  borderRadius: AppStyles.borderRadiusMd,
                  color: AppColors.textHintColor,
                  child: avatarFile == null
                      ? SizedBox(
                          width: 120,
                          height: 120,
                          child: Center(
                            child: Icon(
                              Icons.add_a_photo,
                              size: 36,
                              color: AppColors.textHintColor,
                            ),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: AppStyles.borderRadiusMd,
                          child: Image.file(
                            avatarFile,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.person_outline,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('name'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CustomTextFormField(
                nameController,
                validator: (value) {
                  final name = value?.trim() ?? '';
                  if (name.isEmpty) return 'nameRequired'.tr();
                  if (name.length < 2) return 'invalidName'.tr();
                  return null;
                },
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.phone_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('phone'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CustomTextFormField(
                phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  final phone = value?.trim() ?? '';
                  if (phone.isEmpty) return 'phoneRequired'.tr();
                  if (!RegExp(r'^\+?[0-9\s().-]+$').hasMatch(phone)) {
                    return 'invalidPhoneNumber'.tr();
                  }
                  final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
                  if (digits.length < 7 || digits.length > 15) {
                    return 'invalidPhoneNumber'.tr();
                  }
                  return null;
                },
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.cake_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('dateOfBirth'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CupertinoBtn(
                onPressed: () async {
                  final now = DateTime.now();
                  final initialDate = customerDOB.value ?? now;
                  final pickedDate = await showCustomDatePicker(
                    context,
                    initialDate: initialDate,
                  );
                  if (pickedDate != null) {
                    customerDOB.value = pickedDate;
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 45,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: AppStyles.borderRadiusMd,
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.5),
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.centerLeft,
                  child: customerDOB.value == null
                      ? Text(
                          'selectDateOfBirth'.tr(),
                          style: AppStyles.bodyMedium.textColor(
                            AppColors.textHintColor,
                          ),
                        )
                      : Text(
                          customerDOB.value!.format,
                          style: AppStyles.bodyMedium.textColor(
                            AppColors.textPrimaryColor,
                          ),
                        ),
                ),
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.wc_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('gender'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CupertinoBtn(
                onPressed: () async {
                  await showImagePicker(
                    context: context,
                    onChanged: (file) => customerAvator.value = file.path,
                  );
                },
                child: CustomDropdown<Gender>(
                  value: selectedGender.value,
                  items: Gender.values,
                  onChanged: (value) => selectedGender.value = value,
                  itemsBuilder: (context, genders) => genders.map((gender) {
                    return SeparatedRow(
                      separatorBuilder: () => 8.hGap,
                      children: [Icon(gender.icon), Text(gender.toStr)],
                    );
                  }).toList(),
                  selectedItemBuilder: (context, gender) {
                    return Text(
                      gender.toStr,
                      style: AppStyles.bodyMedium.textColor(
                        AppColors.textPrimaryColor,
                      ),
                    );
                  },
                ),
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.event_available_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('appointmentDate'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CupertinoBtn(
                onPressed: () async {
                  final now = DateTime.now();
                  final initialDate = appointmentDate.value ?? now;
                  final pickedDate = await showCustomDateTimePicker(
                    context,
                    initialDate: initialDate,
                  );
                  if (pickedDate != null) {
                    appointmentDate.value = pickedDate;
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 45,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: AppStyles.borderRadiusMd,
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.5),
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.centerLeft,
                  child: appointmentDate.value == null
                      ? Text(
                          'selectAppointmentDate'.tr(),
                          style: AppStyles.bodyMedium.textColor(
                            AppColors.textHintColor,
                          ),
                        )
                      : Text(
                          appointmentDate.value!.appointmentFormat,
                          style: AppStyles.bodyMedium.textColor(
                            AppColors.textPrimaryColor,
                          ),
                        ),
                ),
              ),
            ),
            FormItem(
              title: SeparatedRow(
                separatorBuilder: () => 8.hGap,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: AppStyles.borderRadiusXs,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text('address'.tr(), style: AppStyles.labelMedium),
                ],
              ),
              child: CustomTextFormField(
                addressController,
                maxLines: 3,
                validator: (value) {
                  final address = value?.trim() ?? '';
                  if (address.isEmpty) return 'addressRequired'.tr();
                  if (address.length < 3) return 'invalidAddress'.tr();
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
