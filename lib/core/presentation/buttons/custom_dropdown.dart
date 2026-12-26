import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class CustomDropdown<T> extends HookWidget {
  const CustomDropdown({
    required this.value,
    required this.onChanged,
    required this.items,
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.labelColor,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
    this.showIndicator,
    this.disable = false,
    this.selectedItemBuilder,
    this.itemsBuilder,
  });

  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final T? value;
  final List<T> items;
  final Color? labelColor;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool? showIndicator;
  final bool? disable;
  final ValueChanged<T?> onChanged;
  final Widget Function(BuildContext, T)? selectedItemBuilder;
  final List<Widget> Function(BuildContext, List<T>)? itemsBuilder;

  @override
  Widget build(BuildContext context) {
    final isDisabled = disable ?? false;
    final radius = borderRadius ?? AppStyles.borderRadiusMd;
    final effectiveBorderColor =
        borderColor ?? AppColors.primary.withValues(alpha: 0.5);

    return SizedBox(
      width: width,
      height: height,
      child: DropdownButtonFormField<T>(
        key: ValueKey(value),
        initialValue: value,
        isExpanded: false,
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: iconColor ?? AppColors.iconColor,
        ),
        selectedItemBuilder: (context) {
          return items.map((item) {
            return DefaultTextStyle(
              style: AppStyles.bodyMedium.copyWith(
                color: AppColors.textHintColor,
                overflow: TextOverflow.ellipsis,
              ),
              child: selectedItemBuilder != null
                  ? selectedItemBuilder!(context, item)
                  : Text(item.toString()),
            );
          }).toList();
        },
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          fillColor:
              backgroundColor ??
              (isDisabled
                  ? AppColors.textHintColor.withValues(alpha: 0.1)
                  : Colors.transparent),
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: effectiveBorderColor, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(
              color: isDisabled ? effectiveBorderColor : AppColors.primary,
              width: 2,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: effectiveBorderColor),
          ),
          border: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: effectiveBorderColor, width: 2),
          ),
        ),
        items: items.asMap().entries.map((e) {
          final isSelected = e.value == value;

          return DropdownMenuItem<T>(
            value: e.value,
            child: Row(
              children: [
                if (showIndicator ?? true)
                  Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                  ),
                if (showIndicator ?? true) 3.hGap,
                Expanded(
                  child: DefaultTextStyle(
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.bodyMedium.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.iconColor,
                    ),
                    child: itemsBuilder != null
                        ? itemsBuilder!(context, items)[e.key]
                        : Text(e.value.toString()),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: isDisabled ? null : onChanged,
      ),
    );
  }
}
