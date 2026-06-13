import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';
import 'package:ta3arof/features/auth/login/domain/repositories/login_repository.dart';

class LoginUsecase
    implements Usecase<Either<Failure, ApiResponse<UserModel>>, LoginEntity> {
  final LoginRepository loginRepository;

  LoginUsecase({required this.loginRepository});

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> call(
    LoginEntity loginEntity,
  ) async {
    return await loginRepository.login(loginEntity);
  }
}
