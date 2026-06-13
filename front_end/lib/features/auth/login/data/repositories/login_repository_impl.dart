import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/login/data/data_sources/remote/login_data_source.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';
import 'package:ta3arof/features/auth/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl extends LoginRepository {
  // ملاحظة: يفضل الحقن باستخدام الـ Interface (LoginDataSource) وليس الـ Impl
  final LoginDataSource loginDataSource;

  LoginRepositoryImpl(this.loginDataSource);

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> login(
    LoginEntity loginEntity,
  ) async {
    try {
      final response = await loginDataSource.login(loginEntity);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(OfflineFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: " $eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
