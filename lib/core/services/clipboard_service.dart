import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_appointment/core/core.dart';

Future<void> copy2Clipboard(
  BuildContext context, {
  required String content,
}) async {
  await Clipboard.setData(ClipboardData(text: content));
  if (context.mounted) {
    Toast.success(context, 'repositoryLinkCopied'.tr());
  }
}
