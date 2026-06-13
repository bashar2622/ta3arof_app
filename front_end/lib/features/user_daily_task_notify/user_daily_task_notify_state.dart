part of 'user_daily_task_notify_bloc.dart';

enum UserDailyNotifyStatus { available, unavailable }

class UserDailyTaskNotifyState extends Equatable {
  final UserDailyNotifyStatus userDailyNotifyStatus;
  const UserDailyTaskNotifyState({
    this.userDailyNotifyStatus = UserDailyNotifyStatus.unavailable,
  });

  UserDailyTaskNotifyState copyWith({
    UserDailyNotifyStatus? userDailyNotifyStatus,
  }) {
    return UserDailyTaskNotifyState(
      userDailyNotifyStatus:
          userDailyNotifyStatus ?? this.userDailyNotifyStatus,
    );
  }

  @override
  List<Object?> get props => [userDailyNotifyStatus];
}
