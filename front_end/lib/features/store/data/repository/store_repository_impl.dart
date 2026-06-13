import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';

import 'package:ta3arof/features/store/data/data_source/remote/store_remote_data_source.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';
import 'package:ta3arof/features/store/domain/repository/store_repository.dart';

class StoreRepositoryImpl extends StoreRepository {
  final StoreRemoteDataSource storeRemoteDataSource;

  StoreRepositoryImpl(this.storeRemoteDataSource);

  @override
  Future<Either<Failure, ApiResponse<StoreResponse>>> getUserStore() async {
    try {
      final response = await storeRemoteDataSource.getuserStore();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, PurchaseModel>> purchase(StoreEntity data) async {
    try {
      final response = await storeRemoteDataSource.purchase(data);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, PurchaseModel>> ecxchangePoints(int planId) async {
    try {
      final response = await storeRemoteDataSource.exchangePoints(planId);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, PurchasePrizeModel>> ecxchangePrize(int planId) async {
    try {
      final response = await storeRemoteDataSource.exchangePrizes(planId);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
