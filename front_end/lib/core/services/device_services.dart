import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

class DeviceServices {
  static void copyToClipboard(
    BuildContext context,
    String text, {
    String message = "تم النسخ",
  }) {
    Clipboard.setData(ClipboardData(text: text)).then((_) {
      // ignore: use_build_context_synchronously
      AppAlerts.showToast(context, message);
    });
  }
}
