import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';
import 'package:ta3arof/features/auth/register/domain/repositories/register_repository.dart';

class RegisterUsecase
    implements
        Usecase<Either<Failure, ApiResponse<UserModel>>, RegisterEntity> {
  final RegisterRepository registerRepository;

  RegisterUsecase({required this.registerRepository});

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> call(
    RegisterEntity registerEntity,
  ) async {
    return await registerRepository.register(registerEntity);
  }
}
