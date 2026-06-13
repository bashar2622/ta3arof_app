import 'package:flutter/material.dart';

class AppConstantce {
  static const double bottomNavigationBarHeight = 70;
  static const String loadingLottie = 'assets/lottie/loading.json';
  static List<String> states = [
    'دمشق',
    'حلب',
    'حمص',
    'اللاذقية',
    'دير الزور',
    'الحسكة',
    'إدلب',
    'الرقة',
    'درعا',
    'القنيطرة',
    'سويداء',
    'طرطوس',
    'حماة',
    'ريف دمشق',
  ];
  static const int duration = 600;
  static const double padding = 16;
  static const phone = '963951323559';
  static const images = 'assets/images/';
  static const logo = '${images}ic_notification.png';

  static const double maxHeight = 400;
  static const double maxWidth = 400;

  static const double cardHeight = 200;

  static const backgroundImage = '${images}background.jpg';
  static const whatssapIcon = 'assets/images/social/whatsapp.png';
  static const telegramIcon = 'assets/images/social/telegram.png';
  static const instagramIcon = 'assets/images/social/instagram.png';

  static const double phoneWidthConstranint = 400;

  static const double borderRadius = 25;

  static BorderRadius get radius => BorderRadius.circular(borderRadius);

  static const accessToken = 'access_token';
  static const String refreshToken = "refresh_token";
  static const String accessExp = "access_token_expires_at";
  static const String refreshExp = "refresh_token_expires_at";
  static const String encryptionKey = 'encryption_key';
  static const String secureBoxkey = 'secure_box_key';
}
