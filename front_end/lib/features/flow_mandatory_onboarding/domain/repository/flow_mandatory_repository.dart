import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:dartz/dartz.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';

abstract class FlowMandatoryRepository {
  Future<Either<Failure, ApiResponse<ProfileModel>>> submit1Step(
    FlowMandatoryEntity flowMandatoryEntity,
  );
  Future<Either<Failure, ApiResponse<ProfileModel>>> submit2Step(
    FlowMandatoryEntity flowMandatoryEntity,
  );
  Future<Either<Failure, ApiResponse<dynamic>>> submit3Step(
    FlowMandatoryEntity flowMandatoryEntity,
  );
  Future<Either<Failure, ApiResponse<ProfileModel>>> locationStep(
    LocationEntity flowMandatoryEntity,
  );
  Future<Either<Failure, ApiResponse<InterestsModel>>> getInterests();
}
