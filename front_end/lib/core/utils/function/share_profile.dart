import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:screenshot/screenshot.dart';
import 'package:social_sharing_plus/social_sharing_plus.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/device_services.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/presentation/screen/profile.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
import 'package:ta3arof/shared/widgets/shared/shared_profile_card.dart';

class ShareProfile {
  static void onSharePressed(
    BuildContext context,
    UserAllDetailsModel currentUserData,
  ) {
    ScreenshotController screenshotController = ScreenshotController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // لتجنب قص المحتوى إذا كان طويلاً
      backgroundColor: Colors.transparent, // لجعل خلفية الـ BottomSheet شفافة
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).scaffoldBackgroundColor, // لون خلفية الـ BottomSheet
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: EdgeInsets.only(
          top: 20,
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom, // لضبط الـ keyboard
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // شريط إغلاق علوي
            Center(
              child: Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "المشاركة",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // هنا نضع بطاقة المشاركة داخل Screenshot
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20), // لتقريب زوايا البطاقة
                child: Screenshot(
                  controller: screenshotController,
                  child: ShareProfileCard(userAllDetails: currentUserData),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "المشاركة عبر",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  buildSocialIcon(
                    icon: Icons.telegram,
                    color: Colors.lightBlue,
                    label: "تليجرام",
                    onTap: () async {
                      final img = await screenshotController.capture();
                      if (img != null) {
                        Functions.shareToPlatform(
                          imageBytes: img,
                          context: context,
                          platform: SocialPlatform.telegram,
                        );
                      }
                    },
                  ),
                  buildSocialIcon(
                    icon: Icons.chat,
                    color: Colors.green,
                    label: "واتساب",
                    onTap: () async {
                      final img = await screenshotController.capture();
                      if (img != null) {
                        Functions.shareToPlatform(
                          // ignore: use_build_context_synchronously
                          context: context,
                          imageBytes: img,
                          platform:
                              SocialPlatform.whatsapp, // نمرر نوع المنصة هنا
                        );
                      }
                    },
                  ),

                  buildSocialIcon(
                    icon: Icons.facebook,
                    color: Colors.blue,
                    label: "فيسبوك",
                    onTap: () async {
                      final img = await screenshotController.capture();
                      if (img != null) {
                        Functions.shareToPlatform(
                          context: context,
                          imageBytes: img,
                          platform:
                              SocialPlatform.facebook, // نمرر نوع المنصة هنا
                        );
                      }
                    },
                  ),

                  buildSocialIcon(
                    icon: Icons.more_horiz_sharp,
                    color: ColorsPalette.secondaryTextColor,
                    label: "المزيد",
                    onTap: () async {
                      final img = await screenshotController.capture();
                      if (img != null) {
                        Functions.shareToSpecificApp(
                          imageBytes: img,
                          destination: ShareDestination.more,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            // أزرار "نسخ الرابط" و "حفظ الصورة"
            ListTile(
              leading: Icon(Icons.link),
              title: Text("انسخ الرابط"),
              onTap: () {
                DeviceServices.copyToClipboard(context, 'https://ta3arof.com');
                Navigator.pop(context); // إغلاق الـ BottomSheet بعد النسخ
              },
            ),
            ListTile(
              leading: Icon(Icons.download),
              title: Text("احفظ الصورة"),
              onTap: () async {
                // 1. إظهار مؤشر التحميل

                LoadingDialog.show(context);
                try {
                  // 2. التقاط الصورة
                  final image = await screenshotController.capture();

                  if (image != null) {
                    // 3. الحفظ في المعرض باستخدام Gal
                    // await Gal. .putUint8(
                    //   image,

                    // );
                    await Gal.putImageBytes(
                      image,
                      name:
                          "profile_share_${DateTime.now().millisecondsSinceEpoch}",
                    );
                    // await Gal.putImage(
                    //   "profile_share_${DateTime.now().millisecondsSinceEpoch}",
                    // );
                    // 4. إغلاق مؤشر التحميل
                    if (context.mounted) LoadingDialog.hide(context);

                    // 5. إظهار رسالة نجاح وإغلاق الـ BottomSheet الأصلي
                    if (context.mounted) {
                      AppAlerts.showToast(
                        context,
                        "✅ تم حفظ الصورة في المعرض بنجاح",
                      );
                      LoadingDialog.hide(context);
                    }
                  }
                } catch (e) {
                  // إغلاق مؤشر التحميل في حال حدوث خطأ
                  if (context.mounted) LoadingDialog.hide(context);
                  debugPrint("Error saving image: $e");
                  if (context.mounted) {
                    AppAlerts.showToast(
                      context,
                      "❌ فشل حفظ الصورة، تأكد من الأذونات",
                    );
                  }
                }
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
