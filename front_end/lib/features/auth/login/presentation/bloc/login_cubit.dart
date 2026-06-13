import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';
import 'package:ta3arof/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase loginUsecase;
  final AuthBloc authBloc; // نمرر الـ AuthBloc لكي نرسل له البيانات فور النجاح

  LoginCubit({required this.loginUsecase, required this.authBloc})
    : super(LoginInitial());

  Future<void> login({required LoginEntity loginParam}) async {
    emit(LoginLoadingState());

    final result = await loginUsecase(loginParam);

    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(LoginOfflineState(message: failure.message));
        } else {
          emit(LoginFailureState(message: failure.message));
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
          remainingSeconds: time,
          id: success.data!.userModel.id,
          avatar: profile.avatar,
          name: profile.name,
          bio: profile.bio,
          gender: profile.gender,
          age: profile.age.toString(),
          isVip: profile.isVip,
          isBoosted: profile.isBoosted,
          isStealth: profile.isStealth,
          canSeeLikes: profile.canSeeLikes,
          points: profile.points,
          coins: profile.coins,
        );

        emit(LoginSuccessState(user: success.data!));
      },
    );
  }
}
