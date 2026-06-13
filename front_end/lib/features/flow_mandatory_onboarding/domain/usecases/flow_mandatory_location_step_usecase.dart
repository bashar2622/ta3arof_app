import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';

class FlowMandatoryLocationStepUsecase
    implements
        Usecase<Either<Failure, ApiResponse<ProfileModel>>, LocationEntity> {
  final FlowMandatoryRepository flowMandatoryRepository;

  FlowMandatoryLocationStepUsecase({required this.flowMandatoryRepository});

  @override
  Future<Either<Failure, ApiResponse<ProfileModel>>> call(
    LocationEntity data,
  ) async {
    return await flowMandatoryRepository.locationStep(data);
  }
}
