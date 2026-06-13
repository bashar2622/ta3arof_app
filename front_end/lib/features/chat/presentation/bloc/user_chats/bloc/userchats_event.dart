part of 'userchats_bloc.dart';

abstract class UserchatsEvent extends Equatable {
  const UserchatsEvent();

  @override
  List<Object> get props => [];
}

class FetchMyChatsEvent extends UserchatsEvent {}
