import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/streak_model.dart';
import 'package:ta3arof/features/streak_system/data/repository/streak_repository.dart';

class GetStreakUseCase {
  final StreakRepository repository;
  GetStreakUseCase(this.repository);

  Future<Either<Failure, StreakModel?>> call() async {
    return await repository.getStreak();
  }
}
