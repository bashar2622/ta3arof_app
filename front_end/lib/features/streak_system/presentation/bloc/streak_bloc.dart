import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import 'package:logger/logger.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:ta3arof/core/utils/api/api_consumer.dart';

import 'package:ta3arof/data/models/streak_model.dart';

import 'package:ta3arof/features/streak_system/domain/usecase/check_in_usecase.dart';

import 'package:ta3arof/features/streak_system/domain/usecase/get_streak_usecase.dart';

part 'streak_event.dart';

part 'streak_state.dart';

class StreakBloc extends Bloc<StreakEvent, StreakState> {
  final CheckInUseCase checkInUseCase;

  final ApiConsumer api;

  final GetStreakUseCase getStreakUseCase;

  final SharedPreferences prefs;

  final Logger _logger = Logger(); // إنشاء نسخة من الـ Logger

  StreakBloc({
    required this.api,

    required this.checkInUseCase,

    required this.getStreakUseCase,

    required this.prefs,
  }) : super(const StreakState()) {
    on<CheckStreakEvent>(_onCheckStreak);

    on<GetStreakEvent>(_onGetStreak);
  }

  Future<void> _onCheckStreak(
    CheckStreakEvent event,

    Emitter<StreakState> emit,
  ) async {
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final lastCheck = prefs.getString('last_check_in');

    _logger.i("Checking Streak... Today: $today, Last Check: $lastCheck");

    if (lastCheck == today) {
      _logger.w("Already checked in today. Redirecting to GetStreakEvent.");

      add(GetStreakEvent());

      return;
    }

    emit(state.copyWith(status: StreakStatus.loading));

    final result = await checkInUseCase();

    result.fold(
      (error) {
        // _logger.e("Check-In Failed: ${error.message}");

        return emit(
          state.copyWith(status: StreakStatus.failure, error: error.message),
        );
      },

      (streak) async {
        await prefs.setString('last_check_in', today);

        return emit(
          state.copyWith(
            status: StreakStatus.success,

            streakModel: streak,

            shouldShow: true,
          ),
        );
      },
    );
  }

  Future<void> _onGetStreak(
    GetStreakEvent event,

    Emitter<StreakState> emit,
  ) async {
    _logger.d("Fetching Streak Data...");

    emit(state.copyWith(status: StreakStatus.loading));

    final result = await getStreakUseCase();

    result.fold(
      (error) {
        _logger.e("Get Streak Failed: $error");

        emit(
          state.copyWith(status: StreakStatus.failure, error: error.message),
        );
      },

      (streak) {
        if (streak == null) {
          _logger.w("No Active Campaign found on Server.");

          emit(state.copyWith(status: StreakStatus.noCampaign));
        } else {
          emit(
            state.copyWith(
              shouldShow: false,

              status: StreakStatus.success,

              streakModel: streak,
            ),
          );
        }
      },
    );
  }
}
