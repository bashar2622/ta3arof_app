part of 'resetpassword_bloc.dart';

abstract class ResetpasswordEvent extends Equatable {
  const ResetpasswordEvent();

  @override
  List<Object> get props => [];
}

class SendOtpEvent extends ResetpasswordEvent {
  final String email;
  const SendOtpEvent(this.email);
}

class VerifyOtpEvent extends ResetpasswordEvent {
  final String email;
  final String otp;
  const VerifyOtpEvent(this.email, this.otp);
}

class ConfirmResetEvent extends ResetpasswordEvent {
  final String email;
  final String otp;
  final String password;
  final String passwordConfirmation;
  const ConfirmResetEvent(
    this.email,
    this.otp,
    this.password,
    this.passwordConfirmation,
  );
}
