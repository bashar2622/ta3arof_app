import 'package:flutter/material.dart';
import 'package:ta3arof/shared/extensions/context.dart';

class LoadingDialog {
  static void show(BuildContext context, {String title = '', desc = ''}) {
    showDialog(
      useRootNavigator: true,
      context: context,
      barrierDismissible: false, // يمنع المستخدم من إغلاقه
      builder: (_) {
        final theme = Theme.of(context);
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {},
          child: Dialog(
            insetPadding: EdgeInsets.all(0), // لمنع التمدد الافتراضي
            backgroundColor: Colors.transparent, // اختياري
            elevation: 0,
            child: Center(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: theme.primaryColor),
                    if (title != '') ...[
                      SizedBox(height: context.appScale.space(4)),
                      Text(title, style: context.theme.textTheme.titleMedium),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static void hide(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
