import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:smart_appointment/core/utils/toast_utils.dart';
import 'package:url_launcher/url_launcher.dart';

abstract final class OpenUrlService {
  //? email
  static Future<bool> email(
    BuildContext context,
    String address, {
    String? subject,
    String? body,
  }) {
    final trimmedAddress = address.trim();
    final atIndex = trimmedAddress.indexOf('@');
    if (atIndex <= 0 ||
        atIndex != trimmedAddress.lastIndexOf('@') ||
        atIndex == trimmedAddress.length - 1 ||
        trimmedAddress.contains(RegExp(r'\s'))) {
      throw ArgumentError.value(address, 'address', 'Must be a valid email.');
    }

    return _launch(
      context,
      Uri(
        scheme: 'mailto',
        path: trimmedAddress,
        queryParameters: {
          if (subject != null && subject.isNotEmpty) 'subject': subject,
          if (body != null && body.isNotEmpty) 'body': body,
        },
      ),
      'somethingWentWrong',
    );
  }

  //? phone
  static Future<bool> phone(BuildContext context, String phoneNumber) {
    final normalizedNumber = phoneNumber.trim().replaceAll(
      RegExp(r'[\s().-]'),
      '',
    );
    if (!RegExp(r'^\+?[0-9]{3,15}$').hasMatch(normalizedNumber)) {
      throw ArgumentError.value(
        phoneNumber,
        'phoneNumber',
        'Must be a valid phone number.',
      );
    }

    return _launch(
      context,
      Uri(scheme: 'tel', path: normalizedNumber),
      'callFailed',
    );
  }

  //? url
  static Future<bool> url(BuildContext context, String value) {
    final uri = Uri.tryParse(value.trim());
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        !{'http', 'https'}.contains(uri.scheme.toLowerCase())) {
      throw ArgumentError.value(
        value,
        'url',
        'Must be an absolute HTTP or HTTPS URL.',
      );
    }

    return _launch(context, uri, 'somethingWentWrong');
  }

  static Future<bool> _launch(
    BuildContext context,
    Uri uri,
    String failureMessageKey,
  ) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      Toast.error(context, failureMessageKey.tr());
    }
    return launched;
  }
}
