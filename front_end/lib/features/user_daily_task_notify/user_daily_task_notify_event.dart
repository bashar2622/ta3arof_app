part of 'user_daily_task_notify_bloc.dart';

abstract class UserDailyTaskNotifyEvent extends Equatable {
  const UserDailyTaskNotifyEvent();

  @override
  List<Object> get props => [];
}

class CheckUserDailyNotifyIsAvailable extends UserDailyTaskNotifyEvent {}
