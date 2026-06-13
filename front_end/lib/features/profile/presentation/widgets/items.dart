import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/profile/data/data_sources/locale/profile_item_data.dart';

Widget buildItem(ProfileItemModel item, BuildContext context) {
  final theme = Theme.of(context);
  final authState = sl<AuthBloc>().state;

  // 2. تحديد هل المستخدم بريميوم أم لا
  final bool isUserPremium = authState.maybeWhen(
    authenticated: (steps, plan) => plan == 'premium' || plan == 'trial',
    orElse: () => false,
  );

  // 3. هل الميزة متاحة لهذا المستخدم؟ (مجانية أو المستخدم بريميوم)
  final bool isAccessible = item.isFree || isUserPremium;

  return GestureDetector(
    onTap: () {
      if (isAccessible) {
        // الميزة متاحة: نفذ الأكشن المعتاد
        item.onTap(context);
      } else {
        HapticFeedback.vibrate();

        // الميزة مغلقة: أظهر نافذة الترقية (Paywall)
        _showUpgradeNotification(context, isAccessible);
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: isAccessible
            ? theme.colorScheme.primary.withValues(alpha: 0.1)
            : Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.secondary.withValues(alpha: 0.1),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // الأيقونة مع خلفية ملونة خفيفة
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item.isFree
                      ? theme.colorScheme.primary.withValues(alpha: 0.1)
                      : Colors.amber.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  color: isAccessible ? theme.colorScheme.primary : Colors.grey,
                  size: 26,
                ),
              ),
              const SizedBox(height: 10),
              // النص
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          // إذا كانت الميزة بريميوم (ليست مجانية) نضع قفل صغير
          if (!item.isFree && !isUserPremium)
            Positioned(
              top: -5,
              right: -5,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock, size: 10, color: Colors.white),
              ),
            ),
        ],
      ),
    ),
  ).animate().scale(duration: 200.ms, curve: Curves.easeOut);
}

class Items extends StatelessWidget {
  const Items({super.key, required this.chunk});

  final int chunk;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: chunkList(profileItemdData, chunk).map((rowItems) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: rowItems.map((item) {
                return Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: buildItem(item, context),
                  ),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}

List<List<T>> chunkList<T>(List<T> list, int chunkSize) {
  List<List<T>> chunks = [];
  for (var i = 0; i < list.length; i += chunkSize) {
    chunks.add(
      list.sublist(
        i,
        i + chunkSize > list.length ? list.length : i + chunkSize,
      ),
    );
  }
  return chunks;
}

void _showUpgradeNotification(BuildContext context, bool isAccessible) {
  final theme = Theme.of(context);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor:
          Colors.transparent, // لجعل خلفية الـ SnackBar الأصلية مخفية
      content:
          Container(
                padding: const EdgeInsets.all(16),
                // height: 90,
                decoration: BoxDecoration(
                  color: Colors.black87.withValues(
                    alpha: 0.9,
                  ), // خلفية داكنة فخمة
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.amber.withValues(alpha: 0.5),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withValues(alpha: 0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // أيقونة التاج مع أنيميشن بسيط
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        FontAwesomeIcons.crown,
                        color: Colors.amber,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 5),
                    // النص
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ميزة مدفوعة",
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            textAlign: TextAlign.center,
                            "احصل على الترقية الان",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // زر الترقية الأنيق
                    TextButton(
                      onPressed: () {
                        // فتح واتساب الأدمن مثلاً
                        // launchUrl(Uri.parse("https://wa.me/9639xxxxxxxx"));
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "اطلب الترقية",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              )
              .animate(
                target: isAccessible ? 0 : 1,
              ) // إذا ضغط وهو غير مسموح سيهتز
              .shake(
                hz: 8, // سرعة الاهتزاز
                duration: 400.ms,
                curve: Curves.easeInOut,
                offset: const Offset(6, 0), // اهتزاز يميناً ويساراً
              )
              .scale(duration: 200.ms),
    ),
  );
}
