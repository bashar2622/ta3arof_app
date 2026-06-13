import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/auth/reset_password/data/data_source/remote/reset_password_data_sources.dart';
import 'package:ta3arof/features/auth/reset_password/domain/entitiy/reset_password_entitiy.dart';
import 'package:ta3arof/features/auth/reset_password/domain/repository/reset_passeod_repository.dart';

class ResetPasswordRepositoryImpl extends ResetPasseodRepository {
  final ResetPasswordDataSources resetPasswordDataSources;
  ResetPasswordRepositoryImpl(this.resetPasswordDataSources);
  @override
  Future<Either<Failure, ApiResponse>> resetPassword(
    ResetPasswordEntitiy data,
  ) async {
    try {
      final response = await resetPasswordDataSources.resetPassword(data);
      return Right(response);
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
  Future<Either<Failure, ApiResponse>> sendOtp(
    ResetPasswordEntitiy data,
  ) async {
    try {
      final response = await resetPasswordDataSources.sendOtp(data);
      return Right(response);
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
  Future<Either<Failure, ApiResponse>> verifyOtp(
    ResetPasswordEntitiy data,
  ) async {
    try {
      final response = await resetPasswordDataSources.verifyOtp(data);
      return Right(response);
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
