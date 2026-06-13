part of 'streak_bloc.dart';

enum StreakStatus { initial, loading, success, failure, noCampaign }

class StreakState extends Equatable {
  final StreakStatus status;
  final StreakModel? streakModel; // الاستغناء عن الحقول الفردية
  final bool shouldShow;
  final String? error;

  const StreakState({
    this.status = StreakStatus.initial,
    this.streakModel,
    this.shouldShow = false,
    this.error,
  });

  // Helper getters لسهولة الوصول في الـ UI
  int get currentDay => streakModel?.currentDay ?? 0;
  int get totalDays => streakModel?.totalDays ?? 0;

  StreakState copyWith({
    StreakStatus? status,
    StreakModel? streakModel,
    bool? shouldShow,
    String? error,
  }) {
    return StreakState(
      status: status ?? this.status,
      streakModel: streakModel ?? this.streakModel,
      shouldShow: shouldShow ?? this.shouldShow,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, streakModel, shouldShow, error];
}
