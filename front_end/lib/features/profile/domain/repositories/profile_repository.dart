import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> getProfile();
  Future<Either<Failure, ApiResponse<InterestsModel>>> getInterests();
  Future<Either<Failure, ApiResponse<ProfileModel>>> updateprofile(
    ProfileUpdateEntity data,
  );
  Future<Either<Failure, ApiResponse<dynamic>>> updateIntersts(List<int> data);
}
