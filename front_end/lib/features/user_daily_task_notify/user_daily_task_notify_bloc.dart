import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'user_daily_task_notify_event.dart';
part 'user_daily_task_notify_state.dart';

class UserDailyTaskNotifyBloc
    extends Bloc<UserDailyTaskNotifyEvent, UserDailyTaskNotifyState> {
  final SharedPreferences sharedPreferences;
  UserDailyTaskNotifyBloc({required this.sharedPreferences})
    : super(UserDailyTaskNotifyState()) {
    on<CheckUserDailyNotifyIsAvailable>((event, emit) async {
      final today = DateTime.now().toIso8601String().substring(0, 10);
      final lastCheck = sharedPreferences.getString('user_daily_last_check_in');
      if (lastCheck == today) {
        return emit(
          state.copyWith(
            userDailyNotifyStatus: UserDailyNotifyStatus.unavailable,
          ),
        );
      } else {
        await sharedPreferences.setString('user_daily_last_check_in', today);
        return emit(
          state.copyWith(
            userDailyNotifyStatus: UserDailyNotifyStatus.available,
          ),
        );
      }
    });
  }
}
