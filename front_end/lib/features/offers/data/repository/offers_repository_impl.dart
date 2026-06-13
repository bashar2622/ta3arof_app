import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/offers/data/data_source/offers_remote_data_source.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';

abstract class OffersRepository {
  Future<Either<Failure, OfferResponse>> getOffers();
  Future<Either<Failure, dynamic>> claimOffers(int id);
}

class OffersRepositoryImpl implements OffersRepository {
  final OffersRemoteDataSource remoteDataSource;
  OffersRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, OfferResponse>> getOffers() async {
    try {
      final response = await remoteDataSource.getOffers();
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
  Future<Either<Failure, dynamic>> claimOffers(int id) async {
    try {
      final response = await remoteDataSource.claimOffers(id);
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
