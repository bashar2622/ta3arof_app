import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/core/utils/usecase.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';

class FlowMandatorySubmitStep3Usecase
    implements
        Usecase<Either<Failure, ApiResponse<dynamic>>, FlowMandatoryEntity> {
  final FlowMandatoryRepository flowMandatoryRepository;

  FlowMandatorySubmitStep3Usecase({required this.flowMandatoryRepository});

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> call(
    FlowMandatoryEntity data,
  ) async {
    return await flowMandatoryRepository.submit3Step(data);
  }
}
