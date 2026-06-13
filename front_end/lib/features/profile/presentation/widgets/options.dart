import 'package:flutter/material.dart';

Widget buildOption(
  VoidCallback? func,
  BuildContext context,
  IconData icon,
  String title, {
  bool isExit = false,
}) {
  return ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: 16),
    leading: Icon(icon, color: isExit ? Colors.red : Colors.black87),
    title: Text(
      title,
      style: TextStyle(
        color: isExit ? Colors.red : Colors.black87,
        fontWeight: FontWeight.w500,
      ),
    ),
    trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
    onTap: () {
      if (isExit) {
      } else {
        func?.call();
      }
    },
  );
}
