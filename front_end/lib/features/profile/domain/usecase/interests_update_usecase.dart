import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';

class InterestsUpdateUsecase
    implements Usecase<Either<Failure, ApiResponse<dynamic>>, List<int>> {
  final ProfileRepository profileRepository;

  InterestsUpdateUsecase({required this.profileRepository});
  @override
  Future<Either<Failure, ApiResponse<dynamic>>> call(List<int> data) async {
    return await profileRepository.updateIntersts(data);
  }
}
