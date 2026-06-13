import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';

class PurchaseCoinsUseCase {
  final StoreRepository storeRepository;

  PurchaseCoinsUseCase({required this.storeRepository});

  Future<Either<Failure, PurchaseModel>> call(StoreEntity data) async {
    return await storeRepository.purchase(data);
  }
}
