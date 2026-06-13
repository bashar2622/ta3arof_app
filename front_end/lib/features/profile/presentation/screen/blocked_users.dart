import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  // نستخدم متغير المستقبل
  late Future<List<dynamic>> _blockedUsersFuture;

  @override
  void initState() {
    super.initState();
    _blockedUsersFuture = _fetchBlockedUsers();
  }

  Future<List<dynamic>> _fetchBlockedUsers() async {
    final response = await sl<ApiConsumer>().get(EndPoint.getBlockedUsers);
    return response['data'] ?? [];
  }

  // دالة موحدة لتحديث الواجهة
  void _refreshData() {
    setState(() {
      _blockedUsersFuture = _fetchBlockedUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("المستخدمين المحظورين"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        // الـ FutureBuilder سيعيد البناء فور تغير هذا المتغير في setState
        future: _blockedUsersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _buildErrorState();
          }

          final users = snapshot.data ?? [];
          if (users.isEmpty) {
            // أضفنا RefreshIndicator هنا أيضاً لكي يتمكن المستخدم من السحب للتحديث حتى لو القائمة فارغة
            return RefreshIndicator(
              onRefresh: () async => _refreshData(),
              child: ListView(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.3),
                  _buildEmptyState(theme),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              _refreshData();
              await _blockedUsersFuture;
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: users.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final user = users[index];
                final profile = user['profile'];

                return ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage: profile['avatar'] != null
                        ? NetworkImage("${EndPoint.images}${profile['avatar']}")
                        : null,
                    child: profile['avatar'] == null
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  title: Text(
                    profile['name'] ?? "مستخدم تعارف",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(user['email'] ?? ""),
                  trailing: TextButton(
                    onPressed: () =>
                        _showUnblockDialog(user['id'], profile['name'] ?? ""),
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                    child: const Text("إلغاء الحظر"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // --- دوال المساعدة ---

  void _showUnblockDialog(int userId, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("إلغاء الحظر"),
        content: Text("هل أنت متأكد من إلغاء حظر $name؟"),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text("تراجع"),
          ),
          ElevatedButton(
            onPressed: () async {
              context.pop();
              await _unblockUser(userId);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text(
              "نعم، فك الحظر",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _unblockUser(int userId) async {
    AppAlerts.showToast(context, "جاري معالجة الطلب...");

    // إرسال المهمة
    await sl<SyncService>().addTask(
      'unblock_$userId',
      '${EndPoint.unblockUser}$userId',
      'POST',
      {},
    );

    // تحديث الشاشة فوراً
    _refreshData();
    context.pop();
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.red),
          const Text("حدث خطأ أثناء جلب البيانات"),
          TextButton(
            onPressed: _refreshData,
            child: const Text("إعادة المحاولة"),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Column(
      children: [
        Icon(Icons.block_flipped, size: 80, color: Colors.grey.shade300),
        const SizedBox(height: 16),
        const Text(
          "لا يوجد مستخدمين محظورين حالياً",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
