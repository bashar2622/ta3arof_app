import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';

class PrizeExchangeUseCase {
  final StoreRepository storeRepository;

  PrizeExchangeUseCase({required this.storeRepository});

  Future<Either<Failure, PurchasePrizeModel>> call(int id) async {
    return await storeRepository.ecxchangePrize(id);
  }
}
