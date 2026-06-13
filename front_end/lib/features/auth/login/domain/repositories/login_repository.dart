import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:dartz/dartz.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';

abstract class LoginRepository {
  Future<Either<Failure, ApiResponse<UserModel>>> login(
    LoginEntity loginEntity,
  );
}
