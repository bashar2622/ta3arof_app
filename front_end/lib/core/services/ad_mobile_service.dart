import 'package:easy_audience_network/easy_audience_network.dart';
import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class AdMobileService {
  // متغير لمنع الضغط المتكرر أثناء التحميل
  static bool _isProcessing = false;

  static void init() {
    EasyAudienceNetwork.init(
      testMode: true, // اجعله false عند الرفع للمتجر
    );
  }

  static void showInterstitialAd({
    required BuildContext context,
    required VoidCallback onComplete,
    String? placementId,
  }) {
    // 1. حماية: إذا كان هناك إعلان يتم تحميله حالياً، لا تفعل شيئاً
    if (_isProcessing) return;

    _isProcessing = true;

    // 2. إظهار اللودر فوراً لمنع تفاعل المستخدم مع الشاشة
    LoadingDialog.show(context);

    final interstitialAd = InterstitialAd(
      placementId ?? InterstitialAd.testPlacementId,
    );

    interstitialAd.listener = InterstitialAdListener(
      onLoaded: () {
        _isProcessing = false; // تحرر المنطق
        interstitialAd.show();
      },
      onDismissed: () {
        LoadingDialog.hide(context);
        interstitialAd.destroy();
        onComplete(); // تنفيذ الانتقال أو الأكشن المطلوب
      },
      onError: (ad, error) {
        _isProcessing = false;
        LoadingDialog.hide(context);
        interstitialAd.destroy();

        // في حال فشل الإعلان، لا نجعل المستخدم ينتظر، نمرره للأكشن مباشرة
        onComplete();
        debugPrint('Ad Error: $error');
      },
    );

    // البدء بالتحميل
    interstitialAd.load();
  }
}
