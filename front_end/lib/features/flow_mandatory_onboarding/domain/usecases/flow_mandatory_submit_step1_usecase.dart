import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';

class FlowMandatorySubmitStep1Usecase
    implements
        Usecase<
          Either<Failure, ApiResponse<ProfileModel>>,
          FlowMandatoryEntity
        > {
  final FlowMandatoryRepository flowMandatoryRepository;

  FlowMandatorySubmitStep1Usecase({required this.flowMandatoryRepository});

  @override
  Future<Either<Failure, ApiResponse<ProfileModel>>> call(
    FlowMandatoryEntity data,
  ) async {
    return await flowMandatoryRepository.submit1Step(data);
  }
}
