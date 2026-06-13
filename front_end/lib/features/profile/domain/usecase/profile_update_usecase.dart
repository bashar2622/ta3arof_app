import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';

class ProfileUpdateUsecase
    implements
        Usecase<
          Either<Failure, ApiResponse<ProfileModel>>,
          ProfileUpdateEntity
        > {
  final ProfileRepository profileRepository;

  ProfileUpdateUsecase({required this.profileRepository});
  @override
  Future<Either<Failure, ApiResponse<ProfileModel>>> call(
    ProfileUpdateEntity data,
  ) async {
    return await profileRepository.updateprofile(data);
  }
}
