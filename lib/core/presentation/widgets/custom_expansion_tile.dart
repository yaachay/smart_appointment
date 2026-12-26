import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

class CustomExpansionTile extends HookWidget {
  const CustomExpansionTile.text({
    required this.title,
    required this.child,
    this.isExpanded = false,
    this.elevation = 1,
    this.borderRadius = BorderRadius.zero,
    super.key,
  }) : titleWidget = null,
       isTextTitle = true;

  const CustomExpansionTile({
    required this.titleWidget,
    required this.child,
    this.isExpanded = false,
    this.elevation = 1,
    this.borderRadius = BorderRadius.zero,
    super.key,
  }) : title = null,
       isTextTitle = false;

  final String? title;
  final Widget? titleWidget;
  final bool isExpanded;
  final bool isTextTitle;
  final double elevation;
  final BorderRadius borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final expanded = useState(isExpanded);
    useEffect(() {
      expanded.value = isExpanded;
      return null;
    }, [isExpanded]);

    return Card(
      elevation: elevation,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      margin: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CupertinoBtn(
            borderRadius: borderRadius,
            onPressed: () => expanded.value = !expanded.value,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
              child: SeparatedRow(
                separatorBuilder: () => 10.hGap,
                children: [
                  Expanded(
                    child: DefaultTextStyle(
                      style: AppStyles.titleSmall.textColor(
                        isExpanded
                            ? AppColors.primary
                            : AppColors.textPrimaryColor,
                      ),
                      child: isTextTitle ? Text(title!) : titleWidget!,
                    ),
                  ),
                  AnimatedRotation(
                    turns: expanded.value ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 24,
                      color: AppColors.textHintColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => SizeTransition(
              sizeFactor: animation,
              axisAlignment: -1,
              child: child,
            ),
            child: expanded.value
                ? Padding(
                    key: const ValueKey('expanded'),
                    padding: const EdgeInsets.fromLTRB(20, 0, 10, 20),
                    child: child,
                  )
                : const SizedBox.shrink(key: ValueKey('collapsed')),
          ),
        ],
      ),
    );
  }
}
