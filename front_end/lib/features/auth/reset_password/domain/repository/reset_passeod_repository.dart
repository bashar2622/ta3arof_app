import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/auth/reset_password/domain/entitiy/reset_password_entitiy.dart';

abstract class ResetPasseodRepository {
  Future<Either<Failure, ApiResponse>> sendOtp(ResetPasswordEntitiy data);
  Future<Either<Failure, ApiResponse>> verifyOtp(ResetPasswordEntitiy data);
  Future<Either<Failure, ApiResponse>> resetPassword(ResetPasswordEntitiy data);
}
