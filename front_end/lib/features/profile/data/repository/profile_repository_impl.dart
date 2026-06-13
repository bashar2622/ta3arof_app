import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/data/data_sources/remote/profile_remote_date_sources.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';
import 'package:ta3arof/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileRemoteDateSources profileRemoteDateSources;

  ProfileRepositoryImpl(this.profileRemoteDateSources);

  @override
  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> getProfile() async {
    try {
      final response = await profileRemoteDateSources.getProfileData();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ApiResponse<ProfileModel>>> updateprofile(
    ProfileUpdateEntity data,
  ) async {
    try {
      final response = await profileRemoteDateSources.updateProfile(data);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "حدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ApiResponse<InterestsModel>>> getInterests() async {
    try {
      final response = await profileRemoteDateSources.loadInerests();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(OfflineFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "حدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ApiResponse>> updateIntersts(List<int> data) async {
    try {
      final response = await profileRemoteDateSources.updateInterests(data);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "حدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
