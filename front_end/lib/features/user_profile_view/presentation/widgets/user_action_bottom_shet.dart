import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';

class UserActionsBottomSheet {
  static void show(
    BuildContext context, {
    required int userId,
    required String userName,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min, // ليأخذ مساحة المحتوى فقط
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // خيار الإبلاغ
              ListTile(
                leading: const Icon(
                  Icons.report_gmailerrorred,
                  color: Colors.orange,
                ),
                title: Text('إبلاغ عن $userName'),
                onTap: () {
                  Navigator.pop(context);
                  // هنا تفتح Dialog الإبلاغ أو تنفذ المهمة
                },
              ),

              // خيار الحظر
              ListTile(
                leading: const Icon(Icons.block, color: Colors.red),
                title: Text('حظر $userName'),
                subtitle: const Text(
                  'لن يتمكن هذا المستخدم من رؤيتك أو مراسلتك',
                ),
                onTap: () {
                  sl<SyncService>().addTask(
                    userId.toString(),
                    '${EndPoint.blockUser}$userId',
                    'POST',
                    {},
                  );
                  context.pop(context);
                  context.pop(context);

                  // هنا تستدعي الـ sl<SyncService>().addTask للحظر
                },
              ),

              // خيار الخصوصية (مثلاً إخفاء الملف عنه فقط)
              ListTile(
                leading: const Icon(Icons.visibility_off_outlined),
                title: const Text('إخفاء ملفي الشخصي عنه'),
                onTap: () => Navigator.pop(context),
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
