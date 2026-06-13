import 'package:flutter/material.dart';

void showCustomDialog({
  required BuildContext context,
  required String title,
  required String message,
  String buttonText = 'موافق',
  required VoidCallback onPressed, // دالة قابلة للتخصيص عند الضغط على الزر
  IconData icon = Icons.info, // أيقونة افتراضية
}) {
  showDialog(
    context: context,
    barrierDismissible: false, // يمنع إغلاق النافذة بالضغط خارجها
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(icon, color: Colors.amber, size: 28),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(message, style: const TextStyle(fontSize: 16)),
        actions: [
          TextButton(
            onPressed: onPressed, // يتم تنفيذ الدالة المرسلة هنا
            child: Text(
              buttonText,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      );
    },
  );
}
