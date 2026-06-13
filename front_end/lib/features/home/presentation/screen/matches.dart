import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MatchesUser extends StatefulWidget {
  const MatchesUser({super.key});

  @override
  State<MatchesUser> createState() => _MatchesGridScreenState();
}

// لا تنسى الـ AutomaticKeepAliveClientMixin لضمان عدم إعادة التحميل عند التنقل في الـ PageView
class _MatchesGridScreenState extends State<MatchesUser>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // ضروري جداً مع الـ Mixin

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // رأس الصفحة بشكل عصري
          const SliverPadding(
            padding: EdgeInsets.only(top: 20, right: 16, left: 16, bottom: 10),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "توافقاتك الجديدة",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    "هؤلاء الأشخاص معجبون بك أيضاً، ابدأ المحادثة الآن!",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),

          // شبكة المستخدمين (Grid)
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عنصرين في كل سطر
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75, // لجعل البطاقة مستطيلة طولياً بشكل أنيق
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _buildMatchCard(index);
                },
                childCount: 10, // بكرة بتجيبها من الـ Bloc (List.length)
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchCard(int index) {
    return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // صورة المستخدم
                Image.asset(
                  'assets/images/profile.jpg', // بكرة بتبدلها بـ CachedNetworkImage
                  fit: BoxFit.cover,
                ),

                // التدرج اللوني السفلي لإبراز الاسم
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                      ],
                    ),
                  ),
                ),

                // معلومات المستخدم (اسم وعمر)
                Positioned(
                  bottom: 12,
                  right: 12,
                  left: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            "سارة، 24",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.verified,
                            color: Colors.blue,
                            size: 14,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // شارة "جديد" (New Badge) بتصميم عصري
                Positioned(
                  top: 10,
                  left: 10,
                  child:
                      Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.pinkAccent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "جديد",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                          .animate(onPlay: (c) => c.repeat())
                          .shimmer(duration: 2.seconds, color: Colors.white30),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms, delay: (index * 100).ms) // ظهور متسلسل
        .moveY(begin: 30, end: 0, curve: Curves.easeOutBack);
  }
}
