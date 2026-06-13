import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/repository/flow_mandatory_repository.dart';

class FlowMandatoryGetInterestsUsecase {
  final FlowMandatoryRepository flowMandatoryRepository;

  FlowMandatoryGetInterestsUsecase({required this.flowMandatoryRepository});

  Future<Either<Failure, ApiResponse<InterestsModel>>> call() async {
    return await flowMandatoryRepository.getInterests();
  }
}
