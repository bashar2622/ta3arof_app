import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/auth/reset_password/domain/entitiy/reset_password_entitiy.dart';
import 'package:ta3arof/features/auth/reset_password/domain/repository/reset_passeod_repository.dart';

class ResetPasswordUseCase
    implements
        Usecase<Either<Failure, ApiResponse<dynamic>>, ResetPasswordEntitiy> {
  final ResetPasseodRepository resetPasseodRepository;

  ResetPasswordUseCase({required this.resetPasseodRepository});
  @override
  Future<Either<Failure, ApiResponse<dynamic>>> call(
    ResetPasswordEntitiy data,
  ) async {
    return await resetPasseodRepository.resetPassword(data);
  }
}
