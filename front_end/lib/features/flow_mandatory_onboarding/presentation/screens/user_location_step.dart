// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/utils/function/error_snackbar.dart';
import 'package:ta3arof/core/services/location_service.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class LocationStep extends StatelessWidget {
  final VoidCallback onNext;

  const LocationStep({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    void onLocationButtonPressed(BuildContext context) async {
      // 1. فحص الصلاحية
      await LocationService.checkLocationPermission(context);

      // 2. إظهار اللودينج
      LocationService.showLocationLoading(context);

      // 3. جلب البيانات
      final addressData = await LocationService.getUserAddress();

      // 4. إغلاق اللودينج
      Navigator.pop(context);

      if (addressData != null) {
        // 5. إظهار ديالوج النجاح وتمرير البيانات له
        LocationService.showSuccessLocation(context, addressData);
        // 6. الانتظار ثانية ثم الانتقال أو إرسال البيانات
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pop(context);
          context.read<FlowmandatoryonboardingBloc>().add(
            SubmitLocationEvent(
              country: addressData.country,
              city: addressData.city,
              countryCode: 'SY',
              long: addressData.long,
              lat: addressData.lat,
            ),
          );
          // إغلاق ديالوج النجاح
          //  onLocationFound(); // تنفيذ الأكشن الرئيسي
        });
      } else {
        // // إظهار رسالة خطأ إذا فشل الجلب
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("فشل تحديد الموقع")));
      }
    }

    return BlocConsumer<
      FlowmandatoryonboardingBloc,
      FlowmandatoryonboardingState
    >(
      listenWhen: (p, c) =>
          p.isSubmittingStep != c.isSubmittingStep ||
          p.error != c.error ||
          p.currentStep != c.currentStep,
      listener: (context, state) {
        if (state.isSubmittingStep) {
          LoadingDialog.show(context, title: 'جاري اعداد بروفايلك ...');
        } else {
          LoadingDialog.hide(context);
        }

        if (state.error != null) {
          showErrorSnackBar(state.error!, context);
        }

        /// الانتقال للخطوة التالية فقط بعد نجاح حقيقي
        if (!state.isSubmittingStep &&
            state.error == null &&
            state.currentStep == 4) {
          onNext.call();
        }
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. الأيقونة المتحركة
              Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.location_on_rounded,
                      size: 80,
                      color: theme.colorScheme.primary,
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .shimmer(duration: 2.seconds, color: Colors.white)
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.1, 1.1),
                    curve: Curves.easeInOut,
                  ),

              const SizedBox(height: 40),

              // 2. النصوص
              Text(
                "أين أنت الآن؟",
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "نحتاج لموقعك لنظهر لك الأشخاص الأكثر قرباً منك، سيتم عرض (المدينة والدولة) فقط في ملفك الشخصي.",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 50),

              // 3. الزر الرئيسي
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () => {onLocationButtonPressed(context)},
                  //() {
                  //LocationService.checkLocationPermission(context);
                  //}, // هون بننادي الدالة اللي بتجيب الموقع
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.gps_fixed),
                  label: const Text(
                    "تحديد موقعي التلقائي",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. ملاحظة الأمان
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 16,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "بيانات موقعك الدقيقة مشفرة وآمنة",
                    style: TextStyle(color: Colors.grey[400], fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
