part of 'login_cubit.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginOfflineState extends LoginState {
  final String message;
  const LoginOfflineState({required this.message});
}

class LoginSuccessState extends LoginState {
  final UserModel user;

  const LoginSuccessState({required this.user});
}

class LoginFailureState extends LoginState {
  final String message;

  const LoginFailureState({required this.message});
}
