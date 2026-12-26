import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/customers/domain/models/customer_filter_data.dart';

Future<CustomerFilterData?> showCustomerFilterDialog(
  BuildContext context, {
  CustomerFilterData? initialData,
}) {
  return showCustomDialog<CustomerFilterData>(
    context: context,
    title: 'filterCustomers'.tr(),
    child: _CustomerFilterDialog(initialData: initialData),
  );
}

class _CustomerFilterDialog extends HookConsumerWidget {
  const _CustomerFilterDialog({this.initialData});

  final CustomerFilterData? initialData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initialGender = initialData?.gender;
    final gender = useState<String>(
      Gender.values.any((item) => item.name == initialGender)
          ? initialGender!
          : 'all',
    );
    final appointmentDate = useState<DateTime?>(initialData?.appointmentDate);

    Future<void> selectAppointmentDate() async {
      final firstDate = DateTime(2000);
      final lastDate = DateTime(2100, 12, 31);
      final currentDate = DateUtils.dateOnly(
        appointmentDate.value ?? DateTime.now(),
      );
      final initialDate = currentDate.isBefore(firstDate)
          ? firstDate
          : currentDate.isAfter(lastDate)
          ? lastDate
          : currentDate;
      final selectedDate = await showCustomDatePicker(
        context,
        initialDate: initialDate,
      );
      if (selectedDate != null && context.mounted) {
        appointmentDate.value = selectedDate;
      }
    }

    void apply() {
      Navigator.of(context).pop(
        CustomerFilterData(
          gender: gender.value == 'all' ? null : gender.value,
          appointmentDate: appointmentDate.value,
        ),
      );
    }

    final dateLabel = appointmentDate.value == null
        ? 'selectAppointmentDate'.tr()
        : appointmentDate.value!.format;

    return SeparatedColumn(
      separatorBuilder: () => 8.vGap,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FilterSectionTitle(icon: Icons.wc_outlined, title: 'gender'.tr()),
        CustomDropdown<String>(
          value: gender.value,
          items: ['all', ...Gender.values.map((gender) => gender.name)],
          height: 45,
          borderRadius: AppStyles.borderRadiusMd,
          borderColor: AppColors.primary.withValues(alpha: 0.5),
          iconColor: AppColors.primary,
          selectedItemBuilder: (context, value) {
            final itemGender = _genderFromValue(value);
            return Text(
              itemGender?.toStr ?? 'allCustomers'.tr(),
              style: AppStyles.bodyMedium.textColor(AppColors.textPrimaryColor),
            );
          },
          itemsBuilder: (context, values) => values.map((value) {
            final itemGender = _genderFromValue(value);
            return SeparatedRow(
              separatorBuilder: () => 8.hGap,
              children: [
                Icon(
                  itemGender?.icon ?? Icons.groups_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
                Text(itemGender?.toString() ?? 'allCustomers'.tr()),
              ],
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) gender.value = value;
          },
        ),
        10.vGap,
        _FilterSectionTitle(
          icon: Icons.event_available_outlined,
          title: 'appointmentDate'.tr(),
        ),
        SizedBox(
          height: 45,
          child: OutlinedButton.icon(
            onPressed: selectAppointmentDate,
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(
              dateLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            style: OutlinedButton.styleFrom(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              side: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.5),
                width: 2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: AppStyles.borderRadiusMd,
              ),
            ),
          ),
        ),
        4.vGap,
        OverflowBar(
          alignment: MainAxisAlignment.spaceBetween,
          spacing: 8,
          overflowAlignment: OverflowBarAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                gender.value = 'all';
                appointmentDate.value = null;
              },
              child: Text('reset'.tr()),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('cancel'.tr()),
            ),
            FilledButton(onPressed: apply, child: Text('applyFilters'.tr())),
          ],
        ),
      ],
    );
  }
}

Gender? _genderFromValue(String value) {
  for (final gender in Gender.values) {
    if (gender.name == value) return gender;
  }
  return null;
}

class _FilterSectionTitle extends StatelessWidget {
  const _FilterSectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SeparatedRow(
      separatorBuilder: () => 8.hGap,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: AppStyles.borderRadiusXs,
          ),
          child: Center(child: Icon(icon, size: 18, color: AppColors.primary)),
        ),
        Text(title, style: AppStyles.labelMedium),
      ],
    );
  }
}
