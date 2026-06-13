import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';

abstract class StoreRepository {
  Future<Either<Failure, ApiResponse<StoreResponse>>> getUserStore();
  Future<Either<Failure, PurchaseModel>> purchase(StoreEntity data);
  Future<Either<Failure, PurchaseModel>> ecxchangePoints(int planId);
  Future<Either<Failure, PurchasePrizeModel>> ecxchangePrize(int planId);
}
