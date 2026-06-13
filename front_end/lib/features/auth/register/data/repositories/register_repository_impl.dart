import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/register/data/data_sources/remote/register_data_source.dart';
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';
import 'package:ta3arof/features/auth/register/domain/repositories/register_repository.dart';

class RegisterRepositoryImpl extends RegisterRepository {
  // ملاحظة: يفضل الحقن باستخدام الـ Interface (LoginDataSource) وليس الـ Impl
  final RegisterDataSource registerDataSource;

  RegisterRepositoryImpl(this.registerDataSource);

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> register(
    RegisterEntity registerEntity,
  ) async {
    try {
      final response = await registerDataSource.register(registerEntity);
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
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
