import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/features/auth/reset_password/domain/entitiy/reset_password_entitiy.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/reset_password_use_case.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/send_otp_use_case.dart';
import 'package:ta3arof/features/auth/reset_password/domain/use_case/verify_otp_use_case.dart';

part 'resetpassword_event.dart';
part 'resetpassword_state.dart';

class ResetpasswordBloc extends Bloc<ResetpasswordEvent, ResetpasswordState> {
  final SendOtpUseCase sendOtpUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  ResetpasswordBloc({
    required this.sendOtpUseCase,
    required this.resetPasswordUseCase,
    required this.verifyOtpUseCase,
  }) : super(ResetpasswordState()) {
    on<SendOtpEvent>((event, emit) async {
      emit(
        state.copyWith(status: ResetPasswordStatus.loading, email: event.email),
      );
      final result = await sendOtpUseCase(
        ResetPasswordEntitiy(email: event.email),
      );
      result.fold(
        (l) {
          return emit(
            state.copyWith(
              errorMessage: l.message,
              status: ResetPasswordStatus.failure,
            ),
          );
        },
        (r) {
          return emit(state.copyWith(status: ResetPasswordStatus.otpSent));
        },
      );
    });

    on<VerifyOtpEvent>((event, emit) async {
      emit(state.copyWith(status: ResetPasswordStatus.loading, otp: event.otp));
      final result = await verifyOtpUseCase(
        ResetPasswordEntitiy(email: event.email, otp: event.otp),
      );
      result.fold(
        (l) {
          return emit(
            state.copyWith(
              errorMessage: l.message,
              status: ResetPasswordStatus.failure,
            ),
          );
        },
        (r) {
          return emit(state.copyWith(status: ResetPasswordStatus.otpVerified));
        },
      );
    });

    on<ConfirmResetEvent>((event, emit) async {
      emit(
        state.copyWith(
          status: ResetPasswordStatus.loading,
          password: event.password,
        ),
      );
      final result = await resetPasswordUseCase(
        ResetPasswordEntitiy(
          email: state.email,
          otp: state.otp,
          password: event.password,
        ),
      );
      result.fold(
        (l) {
          return emit(
            state.copyWith(
              errorMessage: l.message,
              status: ResetPasswordStatus.failure,
            ),
          );
        },
        (r) {
          return emit(state.copyWith(status: ResetPasswordStatus.success));
        },
      );
    });
  }
}
