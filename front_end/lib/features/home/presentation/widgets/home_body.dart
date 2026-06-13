import 'package:flutter/material.dart';
import 'package:ta3arof/features/home/data/datasources/locale/home_screen_data.dart';

class HomeBody extends StatefulWidget {
  // حولناها لـ StatelessWidget لأنها لا تملك حالة داخلية
  final PageController pageController;
  final List filters;
  final ValueChanged<int> value;

  const HomeBody({
    super.key,
    required this.value,
    required this.pageController,
    required this.filters,
  });

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  @override
  Widget build(BuildContext context) {
    // تم حذف الـ Expanded المسبب للخطأ
    return PageView.builder(
      controller: widget.pageController,
      itemCount: widget.filters.length,
      onPageChanged: (index) {
        if (mounted) {
          widget.value(index); // تحديث الـ selectedIndex في الشاشة الأم
        }
      },
      // children: //[AllUser(), Scaffold(), Scaffold()],
      itemBuilder: (context, index) {
        // نضع التغليف هنا لضمان أن كل صفحة داخل الـ PageView تأخذ مساحة صحيحة
        return homeScreensData[index];
      },
    );
  }
}
