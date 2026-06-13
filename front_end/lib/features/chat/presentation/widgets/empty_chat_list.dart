import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';

class EmptyChatList extends StatelessWidget {
  const EmptyChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. الأيقونة الفنية مع ظل ناعم وتدرج
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        ColorsPalette.primaryColor.withValues(alpha: 0.1),
                        Colors.white,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 60,
                      color: ColorsPalette.fourthColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // 2. العنوان الرئيسي
                const Text(
                  "هدوء.. بانتظار التناغم",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 16),

                // 3. النص الشارح للشروط (الاهتمامات والإعجاب المتبادل)
                Text(
                  "ستبدأ المحادثات هنا فور حدوث إعجاب متبادل بينك وبين شخص يشاركك نفس الاهتمامات. نحن نؤمن بأن الحوارات الحقيقية تستحق الانتظار.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[600],
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 50),

                // 4. زر التوجيه الأنيق
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          ColorsPalette.primaryColor, // لون أسود فخم
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      "اكتشف شركاء متوافقين",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 5. نصيحة صغيرة (Micro-copy) لزيادة التفاعل
                Text(
                  textAlign: TextAlign.center,
                  "نصيحة: تحديث اهتماماتك باستمرار يزيد فرص التوافق!",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
