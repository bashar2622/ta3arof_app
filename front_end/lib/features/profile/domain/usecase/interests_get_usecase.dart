import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';

class InterestsGetUsecase {
  final ProfileRepository profile;

  InterestsGetUsecase({required this.profile});

  Future<Either<Failure, ApiResponse<InterestsModel>>> call() async {
    return await profile.getInterests();
  }
}
