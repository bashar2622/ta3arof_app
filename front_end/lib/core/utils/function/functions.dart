import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ta3arof/core/utils/logout_reason.dart';
import 'package:ta3arof/features/notifiication/presentation/screen/notification.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:social_sharing_plus/social_sharing_plus.dart';

class Functions {
  static double buttonWidthConstraint(double screenWidth) {
    // 📱 Mobile
    if (screenWidth < 600) {
      return screenWidth * 0.9;
    }

    // 📲 Tablet
    if (screenWidth < 900) {
      return screenWidth * 0.6;
    }

    // 💻 Laptop
    if (screenWidth < 1200) {
      return 440;
    }

    // 🖥 Desktop
    if (screenWidth < 2225) {
      return 500;
    }

    // 🖥 4K and ultra-wide
    return 520;
  }

  static String getArMessage(AuthLogoutReason reason) {
    String message;
    switch (reason) {
      case AuthLogoutReason.sessionExpired:
      case AuthLogoutReason.refreshTokenFailed:
        message = "انتهت الجلسة لدواعي الأمان، يرجى تسجيل الدخول مجدداً.";
        break;
      case AuthLogoutReason.accountDisabled:
        message = "تم تعطيل هذا الحساب، تواصل مع الدعم.";
        break;
      case AuthLogoutReason.blocked:
        message = "عذراً، تم حظر وصولك لهذا المورد.";
        break;
      case AuthLogoutReason.manual:
        message = "";
      default:
        message = ""; // لا تظهر رسالة عند الخروج اليدوي
    }
    Logger().i(message);
    return message;
  }

  int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  static String countryFlag(String country) {
    String flag = country.toUpperCase().replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397),
    );
    return flag;
  }

  static Future<void> triggerBubbleAchievement(
    ConfettiController confettiController,
  ) async {
    // 1. تشغيل الصوت (فقاعة)
    final player = AudioPlayer();
    await player.play(AssetSource('assets/sounds/achievement.mp3'));

    // 2. هزة خفيفة جداً (بتعطي فخامة للصوت وكأن الموبايل صار حقيقي)
    HapticFeedback.mediumImpact();

    // 3. تشغيل الـ Confetti
    confettiController.play();
  }

  static void setupTimeagoLocale() {
    // إعداد اللغة العربية (يمكنك استبدالها بأي لغة أخرى)
    timeago.setLocaleMessages('ar', timeago.ArMessages());
  }

  static String getJoiningDuration(int userJoiningTimestamp, int serverTime) {
    try {
      // 1. احسب الفرق بين وقت السيرفر الحالي ووقت انضمام المستخدم (بالثواني)
      int diffInSeconds = serverTime - userJoiningTimestamp;

      // 2. استخدم abs() لضمان عدم وجود قيم سالبة بسبب أي خطأ في المزامنة
      diffInSeconds = diffInSeconds.abs();

      // 3. الآن نخبر timeago أن يحسب الوقت بناءً على: (الوقت الحالي للهاتف - الفرق)
      // هذا يضمن أننا نستخدم "مرجع" السيرفر حتى لو ساعة الهاتف خطأ
      DateTime displayDate = DateTime.now().subtract(
        Duration(seconds: diffInSeconds),
      );

      return timeago.format(displayDate, locale: 'ar');
    } catch (e) {
      return "منذ فترة";
    }
  }

  static String formatLastSeen(dynamic timestamp, {int? serverTime}) {
    if (timestamp == null) return "غير نشط";

    // تحويل الـ timestamp إلى int بأمان
    int ts = 0;
    if (timestamp is int) {
      ts = timestamp;
    } else if (timestamp is String) {
      ts = int.tryParse(timestamp) ?? 0;
    }

    if (ts <= 0) return "غير نشط";

    // 1. حساب الوقت الحالي بالثواني (سواء من السيرفر أو الموبايل)
    final int nowInSeconds =
        serverTime ?? (DateTime.now().millisecondsSinceEpoch ~/ 1000);

    // 2. حساب الفرق
    int diffInSeconds = nowInSeconds - ts;
    if (diffInSeconds < 0) diffInSeconds = 0;

    int diffInMinutes = diffInSeconds ~/ 60;
    int diffInHours = diffInMinutes ~/ 60;
    int diffInDays = diffInHours ~/ 24;

    // --- المنطق النسبي الجديد (عربي) ---
    if (diffInMinutes < 10) {
      return "آخر ظهور منذ لحظات";
    }
    if (diffInMinutes < 60) {
      return "آخر ظهور كان قريباً";
    }
    // 1. أقل من يوم
    if (diffInHours < 24) {
      return "آخر ظهور منذ ساعات";
    }

    // 2. من يوم إلى أقل من 7 أيام
    if (diffInDays >= 1 && diffInDays < 7) {
      return "آخر ظهور منذ أيام";
    }

    // 3. من أسبوع إلى أقل من شهر (30 يوم)
    if (diffInDays >= 7 && diffInDays < 30) {
      int weeks = diffInDays ~/ 7;
      if (weeks == 1) return "آخر ظهور منذ أسبوع";
      if (weeks == 2) return "آخر ظهور منذ أسبوعين";
      return "آخر ظهور منذ أسابيع";
    }

    // 4. من شهر إلى أقل من سنة (365 يوم)
    if (diffInDays >= 30 && diffInDays < 365) {
      int months = diffInDays ~/ 30;
      if (months == 1) return "آخر ظهور منذ شهر";
      if (months == 2) return "آخر ظهور منذ شهرين";
      return "آخر ظهور منذ أشهر";
    }

    // 5. أكثر من سنة
    if (diffInDays >= 365) {
      return "آخر ظهور منذ فترة طويلة جداً";
    }

    // احتياطي في حال فشل كل ما سبق (تنسيق تاريخ عادي)
    DateTime date = DateTime.fromMillisecondsSinceEpoch(ts * 1000);
    return "${date.day}/${date.month}/${date.year}";
  }

  static int calculateRemainingTrialSeconds(int trialEndsTimestamp) {
    try {
      // 1. وقت الانتهاء (UTC)
      DateTime expiryUtc = DateTime.fromMillisecondsSinceEpoch(
        trialEndsTimestamp * 1000,
        isUtc: true,
      );

      // 2. وقت الهاتف (UTC)
      DateTime nowUtc = DateTime.now().toUtc();

      // 3. الفرق الصافي (بدون abs)
      Duration diff = expiryUtc.difference(nowUtc);

      // إذا كانت النتيجة سالبة، يعني الهاتف يسبق السيرفر أو الوقت انتهى
      if (diff.isNegative) {
        // هنا المشكلة! إذا ظهرت النتيجة سالبة فوراً رغم أنك سجلت الآن
        // فهذا يعني أن ساعة هاتفك متقدمة عن السيرفر بـ 35 دقيقة
        return 0;
      }

      return diff.inSeconds;
    } catch (e) {
      return 0;
    }
  }

  static int getReminingPeriodTrial({
    required trialEndsAt,
    required int currentTime,
  }) {
    int serverTrialEnd = trialEndsAt;
    int serverNow = currentTime;

    // 1. احسب المدة المتبقية بالثواني بناءً على ساعة السيرفر فقط
    int initialRemainingSeconds = serverTrialEnd - serverNow;

    return initialRemainingSeconds;
  }

  static Future<void> shareToSpecificApp({
    required Uint8List imageBytes,
    required ShareDestination destination,
  }) async {
    // حفظ الصورة مؤقتاً
    final directory = await getApplicationDocumentsDirectory();
    final path = '${directory.path}/share_temp.png';
    final file = File(path);
    await file.writeAsBytes(imageBytes);
    final params = ShareParams(
      files: [XFile(path)],
      uri: Uri.parse('https://ta3arof.com'),
    );
    await SharePlus.instance.share(params);
  }

  static String hashEmail(String email) {
    final parts = email.split('@');

    if (parts.length != 2) return email; // حماية إذا الإيميل غير صحيح

    final name = parts[0];
    final domain = parts[1];

    // نُظهر أول حرفين فقط والباقي نُخفيه
    if (name.length <= 2) {
      return '${name[0]}*****@$domain';
    }

    final visiblePart = name.substring(0, 2);
    return '$visiblePart*****@$domain';
  }

  static Future<void> shareToPlatform({
    required BuildContext context,
    required Uint8List imageBytes,
    required SocialPlatform platform,
  }) async {
    // 1. حفظ الصورة مؤقتاً (لأن المكتبة تطلب مسار String)
    final directory = await getTemporaryDirectory();
    final String imagePath = '${directory.path}/profile_share.png';
    final File file = File(imagePath);
    await file.writeAsBytes(imageBytes);

    // 2. تنفيذ كود المكتبة الذي أرسلته
    try {
      await SocialSharingPlus.shareToSocialMedia(
        platform,
        "انضم إلي في تطبيق تعارف!", // النص المرافق للصورة
        media: imagePath, // مسار الصورة التي التقطناها
        isOpenBrowser: true, // يفتح المتصفح في حال عدم وجود التطبيق
      );
    } catch (e) {
      // ignore: use_build_context_synchronously
      AppAlerts.showToast(context, '${platform.name} غير مثبت على جهازك');
    }
  }

  static String getSectionTitle(DateTime date) {
    final now = DateTime.now();

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return "Today";
    }

    final yesterday = now.subtract(const Duration(days: 1));

    if (date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day) {
      return "Yesterday";
    }

    return "${date.day}/${date.month}/${date.year}";
  }

  static String formatTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) {
      return "${diff.inMinutes} min ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} h ago";
    } else {
      return "${date.day}/${date.month}";
    }
  }

  static NotificationType mapType(String type) {
    switch (type) {
      case 'like':
        return NotificationType.like;
      case 'visit':
        return NotificationType.visit;
      case 'request':
        return NotificationType.request;
      case 'message':
        return NotificationType.message;
      default:
        return NotificationType.like;
    }
  }
  // static String getJoiningDuration(DateTime userJoiningDate) {
  //   DateTime now = DateTime.now();

  //   int years = now.year - userJoiningDate.year;
  //   int months = now.month - userJoiningDate.month;
  //   int days = now.day - userJoiningDate.day;

  //   // If the user's joining month or day is greater than today's, adjust the year/month calculation
  //   if (months < 0 || (months == 0 && days < 0)) {
  //     years--;
  //     months += 12;
  //   }

  //   // If the user's joining day is greater than today, subtract days from months
  //   if (days < 0) {
  //     // final previousMonth = DateTime(now.year, now.month - 1, 1);
  //     days += DateTime(
  //       now.year,
  //       now.month,
  //       0,
  //     ).day; // Get last day's count of previous month
  //     months--;
  //   }

  //   if (years > 0) {
  //     return "$years years ago";
  //   } else if (months > 0) {
  //     return "$months months ago";
  //   } else {
  //     return "$days days ago";
  //   }
  // }
}

enum ShareDestination { whatsapp, facebook, telegram, more, instagram }
