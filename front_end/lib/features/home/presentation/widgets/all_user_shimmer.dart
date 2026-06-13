import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ta3arof/core/utils/responsive/device_info.dart';

class AllUserShimmer extends StatelessWidget {
  final ThemeData theme;
  final DeviceInfo deviceInfo;

  const AllUserShimmer({
    super.key,
    required this.theme,
    required this.deviceInfo,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد الألوان بناءً على باليت الألوان الخاصة بك
    final baseColor = Colors.grey[300];
    final highlightColor = Colors.grey[100];

    return ListView.separated(
      itemCount: 6, // عدد العناصر الوهمية أثناء التحميل
      separatorBuilder: (context, index) => const SizedBox(height: 0),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: baseColor!,
          highlightColor: highlightColor!,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الجانب الأيسر: الصورة وحالة النشاط
                Column(
                  children: [
                    Container(
                      width: deviceInfo.screenWidth * 0.15,
                      height: deviceInfo.screenWidth * 0.15,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 50,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                // الجانب الأيمن: النصوص والأيقونات
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // سطر الأيقونات (Verified/Diamond)
                      Row(
                        children: [
                          Container(width: 16, height: 16, color: Colors.white),
                          const SizedBox(width: 4),
                          Container(width: 16, height: 16, color: Colors.white),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // الاسم والزر الجانبي
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: deviceInfo.screenWidth * 0.3,
                            height: 20,
                            color: Colors.white,
                          ),
                          Container(
                            width: 40,
                            height: 35,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // النص التعريفي (Bio)
                      Container(
                        width: double.infinity,
                        height: 10,
                        margin: const EdgeInsets.only(bottom: 4),
                        color: Colors.white,
                      ),
                      Container(
                        width: deviceInfo.screenWidth * 0.5,

                        height: 10,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      // سطر الاهتمامات (Interests Chips)
                      Row(
                        children: List.generate(
                          3,
                          (i) => Container(
                            width: 50,
                            height: 20,
                            margin: const EdgeInsets.only(left: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
