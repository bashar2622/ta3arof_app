import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';

class GetStoreUseCase {
  final StoreRepository storeRepository;

  GetStoreUseCase({required this.storeRepository});

  Future<Either<Failure, ApiResponse<StoreResponse>>> call() async {
    return await storeRepository.getUserStore();
  }
}
