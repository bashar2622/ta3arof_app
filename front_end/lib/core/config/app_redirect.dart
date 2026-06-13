import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';

class AuthRedirect {
  static String? handleRedirect(GoRouterState state, AuthBloc authBloc) {
    final path = state.matchedLocation;
    final authState = authBloc.state;

    // المسارات التي لا تتطلب تسجيل دخول
    final publicPaths = [
      AppScreensKeys.signUpScreen,
      AppScreensKeys.loginScreen,
      AppScreensKeys.resetPasswordScreen,
    ];
    final bool isPublicPath = publicPaths.contains(path);
    return authState.maybeWhen(
      // 1. في حالة البداية أو التحميل: ابقَ في صفحة الـ Splash
      initial: () => null,
      loading: () => null,

      // 2. حالة مسجل دخول (Authenticated)
      // authenticated: (profileStep, plan) {
      //   // 1. منطق الـ Onboarding (إلزامي إذا لم يكمل الملف)
      //   if (profileStep < 4 && path != AppScreensKeys.flowMandatoryOnboarding) {
      //     return AppScreensKeys.flowMandatoryOnboarding;
      //   }

      //   // 2. إذا كان المسار هو الـ Splash أو الـ Login، وجهه للرئيسية
      //   // لاحظ: أضفنا شرطاً ألا يعيد التوجيه إذا كان المسار أصلاً هو المسار الذي يحاول الذهاب إليه
      //   if (path == '/' || path == AppScreensKeys.splash || isPublicPath) {
      //     if (profileStep >= 4 && path != AppScreensKeys.mainScreen) {
      //       return AppScreensKeys.mainScreen;
      //     }
      //   }

      //   // 3. المهم جداً: إذا لم ينطبق أي شرط من شروط الإعادة، أعد null
      //   // هذا يعني: "يا GoRouter، اسمح للمستخدم بالانتقال للمسار الذي طلبه (مثل Details)"
      //   return null;
      // },
      authenticated: (profileStep, plan) {
        // 1. إذا كان الملف غير مكتمل، وهو ليس في شاشة الـ Flow، وجهه إليها إجبارياً
        if (profileStep < 4) {
          if (path != AppScreensKeys.flowMandatoryOnboarding) {
            return AppScreensKeys.flowMandatoryOnboarding;
          }
          return null; // اسمح له بالبقاء لإكمال الخطوات
        }

        // 2. إذا كان الملف مكتملاً (Step 4) وهو يحاول البقاء في الـ Flow أو الـ Login أو Splash
        // وجهه فوراً للرئيسية
        if (profileStep >= 4) {
          if (path == AppScreensKeys.flowMandatoryOnboarding ||
              path == AppScreensKeys.splash ||
              path == '/' ||
              isPublicPath) {
            return AppScreensKeys.mainScreen;
          }
        }

        return null;
      },

      // 3. حالة غير مسجل (Unauthenticated)
      unauthenticated: (reason) {
        // إذا كان في الـ Splash (/) أو في مسار خاص (مو Public)
        if (path == '/' || !isPublicPath) {
          return AppScreensKeys.loginScreen;
        }
        return null; // اسمح له بالبقاء في صفحات الـ Login/SignUp
      },

      orElse: () => null,
    );
  }
}
