import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';

class ProfileGetUsecase {
  final ProfileRepository profileRepository;

  ProfileGetUsecase({required this.profileRepository});

  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> call() async {
    return await profileRepository.getProfile();
  }
}
