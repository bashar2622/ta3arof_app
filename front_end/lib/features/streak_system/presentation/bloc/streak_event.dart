part of 'streak_bloc.dart';

abstract class StreakEvent extends Equatable {
  const StreakEvent();

  @override
  List<Object> get props => [];
}

/// 🔥 event ذكي (مش check-in مباشرة)
class CheckStreakEvent extends StreakEvent {}

/// fallback لو بدك تجيب فقط بدون check-in
class GetStreakEvent extends StreakEvent {}
