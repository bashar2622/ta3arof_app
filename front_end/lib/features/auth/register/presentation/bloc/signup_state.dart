part of 'signup_cubit.dart';

abstract class SignupState extends Equatable {
  const SignupState();

  @override
  List<Object> get props => [];
}

class SignupInitial extends SignupState {}

class SignupSuccessState extends SignupState {}

class SignupLoadingState extends SignupState {}

class SignupOfflineState extends SignupState {
  final String message;
  const SignupOfflineState({required this.message});
}

class SignupFailureState extends SignupState {
  final String message;
  const SignupFailureState({required this.message});
}
