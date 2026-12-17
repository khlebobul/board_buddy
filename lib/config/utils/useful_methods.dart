import 'dart:io';

import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/shared/widgets/ui/animated_snackbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

// send email
Future<void> sendEmail(
    BuildContext context, String email, String subject) async {
  final message = S.of(context).emailCopied;
  final emailLaunchUri = await emailUri(email, subject);

  try {
    if (await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication)) {
      return;
    }
  } on Exception {
    // Copy the address when the platform cannot open a mail app.
  }

  await Clipboard.setData(ClipboardData(text: email));
  if (!context.mounted) return;
  AnimatedSnackBar.show(
    context,
    message: message,
  );
}

Future<Uri> emailUri(String email, String subject) async {
  final info = await PackageInfo.fromPlatform();
  var device = <String, String>{};
  try {
    device = await const MethodChannel('board_buddy/device_info')
            .invokeMapMethod<String, String>('getInfo') ??
        {};
  } on Exception {
    // Device diagnostics must not prevent opening a feedback email.
  }
  final osName = device['osName'] ?? Platform.operatingSystem;
  final body = '\n\n--------------------------------------\n'
      'Application Name: ${info.appName}\n'
      '$osName: ${device['osVersion'] ?? 'unknown'}\n'
      'Device Model: ${device['model'] ?? 'unknown'}\n'
      'App Version: ${info.version}\n'
      'App Build: ${info.buildNumber}';
  return Uri(
    scheme: 'mailto',
    path: email,
    query: 'subject=${Uri.encodeComponent('$subject Board Buddy')}'
        '&body=${Uri.encodeComponent(body)}',
  );
}

// players number format
String formatPlayerNumber(int number) {
  return number < 10 ? '0$number' : '$number';
}
