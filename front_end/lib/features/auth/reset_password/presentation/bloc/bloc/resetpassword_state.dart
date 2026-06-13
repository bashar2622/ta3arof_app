part of 'resetpassword_bloc.dart';

// تعريف الحالات الفرعية للعملية
enum ResetPasswordStatus {
  initial,
  loading,
  otpSent,
  otpVerified,
  success,
  failure,
}

class ResetpasswordState extends Equatable {
  final String email;
  final String otp;
  final String password;
  final ResetPasswordStatus status;
  final String? errorMessage;

  const ResetpasswordState({
    this.email = '',
    this.otp = '',
    this.password = '',
    this.status = ResetPasswordStatus.initial,
    this.errorMessage,
  });

  // دالة copyWith أساسية لتحديث جزء من البيانات مع الحفاظ على الباقي
  ResetpasswordState copyWith({
    String? email,
    String? otp,
    String? password,
    ResetPasswordStatus? status,
    String? errorMessage,
  }) {
    return ResetpasswordState(
      email: email ?? this.email,
      otp: otp ?? this.otp,
      password: password ?? this.password,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [email, otp, password, status, errorMessage];
}
