import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/data/data_sources/remote/flow_mandatory_data_sources.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';

class FlowMandatoryRepositoryImpl extends FlowMandatoryRepository {
  final FlowMandatoryDataSources flowMandatoryDataSources;

  FlowMandatoryRepositoryImpl(this.flowMandatoryDataSources);

  @override
  Future<Either<Failure, ApiResponse<ProfileModel>>> submit1Step(
    FlowMandatoryEntity data,
  ) async {
    try {
      final response = await flowMandatoryDataSources.storage1Step(data);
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
  Future<Either<Failure, ApiResponse<ProfileModel>>> submit2Step(
    FlowMandatoryEntity data,
  ) async {
    try {
      final response = await flowMandatoryDataSources.storage2Step(data);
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
  Future<Either<Failure, ApiResponse<dynamic>>> submit3Step(
    FlowMandatoryEntity data,
  ) async {
    try {
      final response = await flowMandatoryDataSources.storage3Step(data);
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
      final response = await flowMandatoryDataSources.loadInerests();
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
  Future<Either<Failure, ApiResponse<ProfileModel>>> locationStep(
    LocationEntity flowMandatoryEntity,
  ) async {
    try {
      final response = await flowMandatoryDataSources.locationStore(
        flowMandatoryEntity,
      );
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
