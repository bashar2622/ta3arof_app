import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart'; // تأكد من المسار الصحيح
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/constantse/color_palette.dart'; // تأكد من المسار الصحيح
import 'package:ta3arof/data/models/user_all_details_model.dart'; // تأكد من المسار الصحيح

class ShareProfileCard extends StatelessWidget {
  final UserAllDetailsModel userAllDetails; // بيانات المستخدم
  final String deepLinkBaseUrl =
      "https://www.ta3arof.com/"; // رابط ديب لينك للمشاركة

  const ShareProfileCard({super.key, required this.userAllDetails});

  @override
  Widget build(BuildContext context) {
    final profileData = userAllDetails.profile!;
    final theme = Theme.of(context);

    // نستخدم Container كخلفية بيضاء للبطاقة بأكملها لضمان أن الصورة الملتقطة تكون بخلفية بيضاء
    return Container(
      color: Colors.white, // خلفية بيضاء لبطاقة المشاركة
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // لجعل العمود يأخذ المساحة التي يحتاجها فقط
        children: [
          // 1. الجزء العلوي (HelloTalk Banner)
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: ColorsPalette
                  .primaryColor, // استخدم لون بنفسجي مناسب من الـ Palette
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Ta3arof", // أو اسم تطبيقك
                      style: theme.textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset(AppConstantce.logo, width: 60, height: 60),
                  ],
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "انضم إلى مجتمع تعارف !",
                    textAlign: TextAlign.right,
                    style: theme.textTheme.headlineSmall!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // "كونيتشيوا" والفقاعات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "こんにちは",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text("你好", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 2. الجزء الأوسط (QR Code ومعلومات المستخدم)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // تفاصيل المستخدم على اليمين
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30, // حجم أصغر ليتناسب مع التصميم
                      backgroundImage: NetworkImage(
                        EndPoint.images + profileData.avatar,
                      ),
                      backgroundColor: Colors.grey[200],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      profileData.name,
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      profileData.identifier,
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              // QR Code على اليسار
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: QrImageView(
                    data: profileData.identifier, // رابط ملف المستخدم
                    version: QrVersions.auto,

                    errorStateBuilder: (cxt, err) {
                      return const Center(
                        child: Text(
                          "عذراً، حدث خطأ في تحميل الكود",
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
