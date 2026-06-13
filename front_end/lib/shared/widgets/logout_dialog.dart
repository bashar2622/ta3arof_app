import 'package:flutter/material.dart';

void showLogoutDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    barrierDismissible: false, // يمنع إغلاق النافذة بالضغط خارجها
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.security_rounded, color: Colors.amber, size: 28),
            const SizedBox(width: 10),
            Text(
              'تنبيه أمان',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(message, style: const TextStyle(fontSize: 16)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // إغلاق الدايلوج
            },
            child: Text(
              'تسجيل الدخول',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      );
    },
  );
}
