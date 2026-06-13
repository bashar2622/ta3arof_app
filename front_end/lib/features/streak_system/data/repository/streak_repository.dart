import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/streak_model.dart';
import 'package:ta3arof/features/streak_system/data/data_source/streak_remote_data_scource.dart';

abstract class StreakRepository {
  Future<Either<Failure, StreakModel>> checkIn();
  Future<Either<Failure, StreakModel?>> getStreak();
}

class StreakRepositoryImpl implements StreakRepository {
  final StreakRemoteDataSource remoteDataSource;
  StreakRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, StreakModel>> checkIn() async {
    try {
      final response = await remoteDataSource.checkIn();
      return Right(response.streakModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, StreakModel?>> getStreak() async {
    try {
      final response = await remoteDataSource.getStreak();
      if (response['data'] == null) return const Right(null);
      return Right(StreakModel.fromJson(response['data']));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
