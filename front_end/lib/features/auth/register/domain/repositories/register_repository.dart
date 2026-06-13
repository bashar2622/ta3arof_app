import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:dartz/dartz.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';

abstract class RegisterRepository {
  Future<Either<Failure, ApiResponse<UserModel>>> register(
    RegisterEntity registerEntity,
  );
}
