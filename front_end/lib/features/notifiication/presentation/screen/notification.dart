import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';
import 'package:ta3arof/features/notifiication/presentation/bloc/notification_bloc.dart';
import 'package:ta3arof/features/notifiication/presentation/widget/shimmer.dart';

import 'package:ta3arof/shared/widgets/cutom_empty_data.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<NotificationBloc>()..add(FetchNotification()),
      child: NotifBody(),
    );
  }
}

class NotifBody extends StatefulWidget {
  const NotifBody({super.key});

  @override
  State<NotifBody> createState() => _NotifBodyState();
}

class _NotifBodyState extends State<NotifBody> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    bool isFetching = false;

    _controller.addListener(() {
      if (_controller.position.pixels >=
              _controller.position.maxScrollExtent - 200 &&
          !isFetching) {
        isFetching = true;

        context.read<NotificationBloc>().add(
          LoadMoreNotifications(nexPage: ''),
        );

        Future.delayed(const Duration(milliseconds: 500), () {
          isFetching = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Map<String, List<NotificationModel>> groupNotifications(
      List<NotificationModel> list,
    ) {
      final Map<String, List<NotificationModel>> grouped = {};

      for (var n in list) {
        DateTime? safeDate;

        try {
          safeDate = DateTime.parse(n.createdAt);
        } catch (_) {
          safeDate = null;
        }

        final key = safeDate != null
            ? Functions.getSectionTitle(DateTime.parse(n.createdAt))
            : "غير معروف";
        if (!grouped.containsKey(key)) {
          grouped[key] = [];
        }

        grouped[key]!.add(n);
      }

      return grouped;
    }

    List<NotificationItem> buildList(
      Map<String, List<NotificationModel>> grouped,
    ) {
      final List<NotificationItem> list = [];

      grouped.forEach((key, value) {
        list.add(NotificationItem.section(key));

        for (var n in value) {
          list.add(NotificationItem.item(n));
        }
      });

      return list;
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "اشعاراتي",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state.status == NotificationStatus.loading) {
            return NotificationShimmer();
          }
          if (state.error != '' && state.status == NotificationStatus.failure) {
            return CustomEmptyData(title: state.error);
          }
          // if (state.status == NotificationStatus.success) {
          final data = state.data;
          final grouped = groupNotifications(data);
          final items = buildList(grouped);
          state.data.where((element) => element.isRead == false).map((e) {
            sl<SyncService>().addTask(e.id, EndPoint.markAllAsRead, 'POST', {});
          });
          return data.isEmpty
              ? CustomEmptyData(title: 'اشعارات')
              : RefreshIndicator(
                  onRefresh: () async {
                    context.read<NotificationBloc>().add(FetchNotification());
                  },
                  child: ListView.builder(
                    controller: _controller,
                    itemCount:
                        items.length +
                        (state.status == NotificationStatus.loadingMore
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {
                      /// 🔻 loading footer
                      if (index >= items.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final item = items[index];

                      /// 🔹 Section Title
                      if (item.section != null) {
                        return _SectionTitle(item.section!);
                      }

                      // ... داخل الـ itemBuilder
                      final n = item.notification!;

                      return Dismissible(
                        key: Key(n.id), // الـ id أصبح String أصلاً
                        direction: DismissDirection.endToStart,
                        // ... الباك جراوند كما هي
                        onDismissed: (_) {
                          // استخدمنا الـ id النصي مباشرة
                          sl<SyncService>().addTask(
                            n.id,
                            '${EndPoint.deleteNotification}${n.id}',
                            'POST',
                            {},
                          );
                        },
                        child: GestureDetector(
                          onTap: () {
                            // منطق التنقل بناءً على النوع
                            if (n.type == 'like' || n.type == 'visit') {
                              // يمكنك الانتقال لبروفايل الشخص الذي أعجب بك
                              // context.push(AppScreensKeys.userProfile, extra: n.actorId);
                            }
                          },
                          child: _NotificationTile(
                            image: n.actorAvatar ?? '', // التعامل مع الصورة
                            name: '',
                            message: n.message,
                            time: n
                                .createdAt, // نعرض النص القادم من الـ API مباشرة (منذ دقيقة)
                            type: Functions.mapType(n.type),
                            isRead: n.isRead, // سنمرر حالة القراءة للـ Tile
                          ),
                        ),
                      );
                    },
                  ),
                );
        },
      ),
    );
  }
}

/// -----------------------------
/// NOTIFICATION TYPES
/// -----------------------------
enum NotificationType { request, like, visit, message }

/// -----------------------------
/// SECTION TITLE
/// -----------------------------
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey[700],
        ),
      ),
    );
  }
}

/// -----------------------------
/// NOTIFICATION TILE
/// -----------------------------
class _NotificationTile extends StatelessWidget {
  final String name;
  final String image;
  final String message;
  final String time;
  final NotificationType type;
  final bool isRead; // إضافة هذا الحقل

  const _NotificationTile({
    required this.name,
    required this.image,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead, // تفعيل الحقل
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // تغيير اللون إذا كان غير مقروء (مثلاً لون أزرق خفيف جداً)
        color: isRead ? Colors.white : Colors.blue.withValues(alpha: 0.05),
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          /// Avatar
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.grey[200],
            backgroundImage: image.isNotEmpty
                ? NetworkImage('${EndPoint.images}$image')
                : null,
            child: image.isEmpty ? const Icon(Icons.person) : null,
          ),

          const SizedBox(width: 12),

          /// Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.black87,
                    // جعل الخط أسمك قليلاً للإشعارات غير المقروءة
                    fontWeight: isRead ? FontWeight.normal : FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  Functions.formatTime(DateTime.parse(time)),
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          /// Action icon
          _buildIcon(),

          // إضافة نقطة صغيرة إذا لم يكن مقروءاً
          if (!isRead)
            Container(
              margin: const EdgeInsets.only(right: 4),
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
  // ... باقي الدوال كما هي

  Widget _buildIcon() {
    switch (type) {
      case NotificationType.request:
        return _icon(Icons.person_add, Colors.blue);
      case NotificationType.like:
        return _icon(Icons.favorite, Colors.pink);
      case NotificationType.visit:
        return _icon(Icons.remove_red_eye, Colors.orange);
      case NotificationType.message:
        return _icon(Icons.chat_bubble, Colors.green);
    }
  }

  Widget _icon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
