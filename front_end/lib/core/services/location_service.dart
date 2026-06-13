import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

class LocationService {
  static Future<LocationEntity?> getUserAddress() async {
    try {
      // 1. جيب الإحداثيات الحالية (الأرقام)
      Position position = await Geolocator.getCurrentPosition();

      // 2. تحويل الأرقام لعنوان نصي (Reverse Geocoding)
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      // 3. استخراج الدولة والمدينة من أول نتيجة
      Placemark place = placemarks[0];
      print(place);
      return LocationEntity(
        country: place.country ?? "غير معروف",
        city: place.administrativeArea ?? place.locality ?? "غير معروف",
        long: position.latitude,
        lat: position.longitude,
        countryCode: place.isoCountryCode ?? 'SY',
      );
    } catch (e) {
      return null;
    }
  }

  static Future<void> checkLocationPermission(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. هل خدمة الـ GPS شغالة بالموبايل؟
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      AppAlerts.showToast(
        context,
        'الرجاء تفعيل خدمة الـ GPS بالموبايل لنتمكن من متابعة خدمتك.',
      );
      // _showLocationDialog(
      //   context,
      //   "",
      // );
      return;
    }

    // 2. هل المستخدم معطي "سماحية" (Permission)؟
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // إذا رفض للمرة الثانية
        _showPersistentBlocker(context);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // إذا كبس "عدم السؤال مرة أخرى" - هون لازم يروح عالإعدادات يدوياً
      _showPersistentBlocker(context, isPermanent: true);
      return;
    }
  }

  static void showLocationLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            const Text("جاري تحديد موقعك بدقة...").animate().fadeIn().scale(),
          ],
        ),
      ),
    );
  }

  static void showSuccessLocation(
    BuildContext context,
    LocationEntity location,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 80,
            ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            const SizedBox(height: 20),
            const Text(
              "تم تحديد موقعك بنجاح!",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // هون بنستخدم الـ address اللي مررناه للدالة
            Text(
              "لقطنا موقعك.. يا هلا بأهل ${location.city} 📍,${Functions.countryFlag(location.countryCode)}",
              style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }
}

void _showPersistentBlocker(BuildContext context, {bool isPermanent = false}) {
  showDialog(
    context: context,
    barrierDismissible: false, // مستحيل يسكرها بالضغط برا
    builder: (context) => PopScope(
      canPop: false, // مستحيل يرجع لورا بزر الموبايل
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.location_off, color: Colors.red, size: 50),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "الموقع ضروري للتعارف!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              "يا هلا بك! تطبيق (تعارف) بيعتمد كلياً على موقعك عشان يوصلك بالناس اللي حولك. بدون صلاحية الموقع، ما رح تقدر تستخدم ميزات التطبيق.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () async {
                if (isPermanent) {
                  await Geolocator.openAppSettings(); // يفتحه بالإعدادات
                } else {
                  // يطلب الإذن مرة تانية
                  Navigator.of(context).pop();
                  LocationService.checkLocationPermission(context);
                }
              },
              child: Text(
                isPermanent ? "افتح الإعدادات" : "إعطاء الصلاحية الآن",
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
