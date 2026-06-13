import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/storage/hive_token_storage.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';
import 'package:ta3arof/features/auth/register/domain/usecases/register_usecase.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final RegisterUsecase registerUsecase;
  final AuthBloc authBloc; // نمرر الـ AuthBloc لكي نرسل له البيانات فور النجاح

  SignupCubit({required this.registerUsecase, required this.authBloc})
    : super(SignupInitial());

  Future<void> register({required RegisterEntity registerEntity}) async {
    emit(SignupLoadingState());

    final result = await registerUsecase(registerEntity);

    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(SignupOfflineState(message: failure.message));
        } else {
          emit(SignupFailureState(message: failure.message));
        }
      },
      (success) {
        final token = success.data!.tokenPair;
        final profile = success.data!.userModel.profileModel;
        authBloc.add(
          AuthEvent.setAuthenticated(
            plan: success.data!.userModel.plan!,
            profileStep: success.data!.userModel.profileModel.profileStep,
            accessToken: token.accessToken,
            refreshToken: token.refreshToken,
            accessExpIso:
                token.accessTokenExpiresAt?.toUtc().toIso8601String() ??
                DateTime.now().toUtc().toIso8601String(),
            refreshExpIso:
                token.refreshTokenExpiresAt?.toUtc().toIso8601String() ??
                DateTime.now().toUtc().toIso8601String(),
          ),
        );
        int time = Functions.getReminingPeriodTrial(
          trialEndsAt: success.data!.userModel.trialEndsAt,
          currentTime: success.data!.userModel.currentTime,
        );
        sl<SharedPreferenceStorage>().saveProfileData(
          isVip: profile.isVip,
          isBoosted: profile.isBoosted,
          isStealth: profile.isStealth,
          canSeeLikes: profile.canSeeLikes,
          points: profile.points,
          coins: profile.coins,
          remainingSeconds: success.data!.userModel.trialEndsAt,
          id: success.data!.userModel.id,
          avatar: profile.avatar,
          name: profile.name,
          bio: profile.bio,
          gender: profile.gender,
          age: profile.age.toString(),
        );
        setupFcmToken();
        emit(SignupSuccessState());
      },
    );
  }
}

Future<void> setupFcmToken() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  // 1. طلب الإذن من المستخدم (ضروري لـ iOS و Android 13+)
  NotificationSettings settings = await messaging.requestPermission();

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    // 2. جلب التوكن الفريد للجهاز
    String? token = await messaging.getToken();
    print("My FCM Token: $token");

    // 3. إرسال التوكن لسيرفر لارافيل ليتم حفظه في قاعدة البيانات
    if (token != null) {
      await sendTokenToLaravel(token);
    }
  }
}

Future<void> sendTokenToLaravel(String token) async {
  final accessToken = sl<HiveStorageService>().readAccessToken;

  final url = Uri.parse(EndPoint.updateFcmKey);
  // تأكد من إرسال الـ Token في الـ Header للتعرف على المستخدم (Auth Token)
  await http.post(
    url,
    body: {'fcm_token': token},
    headers: {'Authorization': 'Bearer $accessToken'},
  );
}
