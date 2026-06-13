import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';

class ExchangePointsUsecase {
  final StoreRepository storeRepository;

  ExchangePointsUsecase({required this.storeRepository});

  Future<Either<Failure, PurchaseModel>> call(int id) async {
    return await storeRepository.ecxchangePoints(id);
  }
}
