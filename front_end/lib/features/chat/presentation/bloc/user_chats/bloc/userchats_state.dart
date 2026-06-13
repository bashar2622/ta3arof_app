part of 'userchats_bloc.dart';

abstract class UserchatsState extends Equatable {
  const UserchatsState();

  @override
  List<Object> get props => [];
}

class UserchatsInitial extends UserchatsState {}

class MychatsLoading extends UserchatsState {} // عند فتح الشات لأول مرة

class MychatsLoaded extends UserchatsState {
  final List<UserChatModel> chats;
  const MychatsLoaded(this.chats);
}

class MychatsError extends UserchatsState {
  final String message;
  const MychatsError(this.message);
}
