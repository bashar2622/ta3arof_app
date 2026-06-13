import 'package:flutter_bloc/flutter_bloc.dart';
// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/logout_reason.dart';
import 'package:ta3arof/core/utils/storage/hive_token_storage.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart'; // تأكد من المسار
part 'auth_bloc.freezed.dart';

// --- الأحداث (Events) ---
@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.initApp() = _InitApp;
  const factory AuthEvent.updatePlan({required String newPlan}) = _UpdatePlan;
  const factory AuthEvent.logOut({
    @Default(AuthLogoutReason.manual) AuthLogoutReason reason,
  }) = _LogOut;
  const factory AuthEvent.updateProfileStep({required int newStep}) =
      _UpdateProfileStep;
  const factory AuthEvent.setAuthenticated({
    required String accessToken,
    required String refreshToken,
    required int profileStep,
    required String plan,
    required String accessExpIso,
    required String refreshExpIso,
  }) = _SetAuthenticated;
}

// --- الحالات (States) ---
@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated({
    required int profileSteps,
    @Default('free') String plan, // أضفنا الخطة هنا مع قيمة افتراضية
  }) = _Authenticated;
  const factory AuthState.unauthenticated({required AuthLogoutReason reason}) =
      _Unauthenticated;
}

// --- المحرك (Bloc) ---
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final HiveStorageService storage;

  AuthBloc({required this.storage}) : super(const AuthState.initial()) {
    // 1. حدث تهيئة التطبيق عند الفتح
    // on<_InitApp>((event, emit) async {
    //   final access = storage.readAccessToken;
    //   if (access != null && access.isNotEmpty) {
    //     int profileStep = storage.profileStep ?? 0;
    //     emit(AuthState.authenticated(profileSteps: profileStep));
    //   } else {
    //     emit(const AuthState.unauthenticated(reason: AuthLogoutReason.manual));
    //   }
    // });
    on<_InitApp>((event, emit) async {
      final stopwatch = Stopwatch()..start();
      final access = storage.readAccessToken;
      final int profileStep = storage.profileStep ?? 0;
      final String plan =
          storage.readPlan ??
          'free'; // افترضت وجود دالة readPlan في الـ storage
      stopwatch.stop();
      const int minAnimationDuration = 3000;
      final int elapsed = stopwatch.elapsedMilliseconds;
      final int sleepTime = minAnimationDuration - elapsed;
      if (sleepTime > 0) {
        await Future.delayed(Duration(milliseconds: sleepTime));
      }
      if (access != null && access.isNotEmpty) {
        emit(AuthState.authenticated(profileSteps: profileStep, plan: plan));
      } else {
        emit(const AuthState.unauthenticated(reason: AuthLogoutReason.manual));
      }
    });
    // 2. معالجة تحديث الخطة (Silent Update)
    on<_UpdatePlan>((event, emit) async {
      state.maybeWhen(
        authenticated: (steps, oldPlan) async {
          await storage.savePlan(
            plan: event.newPlan,
          ); // حفظ الخطة الجديدة في Hive
          emit(
            AuthState.authenticated(profileSteps: steps, plan: event.newPlan),
          );
        },
        orElse: () {},
      );
    });
    // 2. تحديث خطوة الملف الشخصي
    on<_UpdateProfileStep>((event, emit) async {
      await storage.saveProfileStep(profileStep: event.newStep);
      emit(AuthState.authenticated(profileSteps: event.newStep));
    });

    // 3. حدث تسجيل الدخول بنجاح أو تجديد التوكن
    on<_SetAuthenticated>((event, emit) async {
      await storage.saveTokens(
        accessToken: event.accessToken,
        refreshToken: event.refreshToken,
        accessExpiresAt: event.accessExpIso,
        refreshExpiresAt: event.refreshExpIso,
      );

      await storage.saveProfileStep(profileStep: event.profileStep);
      await storage.savePlan(plan: event.plan); // حفظ الخطة
      emit(
        AuthState.authenticated(
          profileSteps: event.profileStep,
          plan: event.plan,
        ),
      );
    });

    // 4. حدث تسجيل الخروج (يدوي أو قسري من الـ Interceptor)
    on<_LogOut>((event, emit) async {
      // تنظيف الذاكرة المحلية (Hive)
      await storage.clearTokens();
      sl<SharedPreferenceStorage>().clear();

      // إرسال حالة "غير مسجل" مع ذكر السبب ليتم التقاطه في الـ UI
      emit(AuthState.unauthenticated(reason: event.reason));
    });
  }
}
