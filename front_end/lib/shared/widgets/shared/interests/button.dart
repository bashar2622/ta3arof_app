import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';

Widget buildSubmitButton({
  required bool canProceed,
  required VoidCallback onSubmit,
  required BuildContext context,
}) {
  return CustomButton(
    label: canProceed ? "أنهيت الاختيار! استمرار" : "اختر اهتمامات إضافية",

    onPressed: canProceed
        ? onSubmit
        : () {
            AppAlerts.showToast(
              context,
              'يرجى اختيار الحد الأدنى من الاهتمامات',
            );
          },
  );
}
