import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/home/data/datasources/locale/home_local_data_source.dart';
import 'package:ta3arof/features/home/data/datasources/remote/home_data_source.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';
import 'package:ta3arof/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeDataSource homeDataSource;
  //final HomeLocalDatSourceImpl localDatSourceImpl;
  HomeRepositoryImpl(this.homeDataSource); //this.localDatSourceImpl);

  @override
  Future<Either<Failure, HomeModel>> getAllUsers() async {
    try {
      final response = await homeDataSource.getAllUsers();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(OfflineFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: e.toString(), //"حدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ApiResponse<HomeModel>>> getNearbyUsers() async {
    try {
      final response = await homeDataSource.getNearbyUsers();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(OfflineFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: e.toString(), //"حدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}

/**
 * @override
Future<Either<Failure, List<CachedUserModel>>> getAllUsers(int page) async {
  try {
    /// 🔹 1. حاول تجيب من API
    final response = await homeDataSource.getAllUsers(page);

    /// 🔹 2. حوله لكاش
    final cached = response.data
        .map((e) => CachedUserModel.fromUser(e))
        .toList();

    /// 🔹 3. خزّن
    await local.cacheUsers(page, cached);

    /// 🔹 4. رجّع البيانات
    return Right(cached);
  }

  /// ❌ إذا فشل السيرفر
  on ServerException catch (e) {
    return Left(ServerFailure(errorModel: e.errorModel));
  }

  /// 🔌 إذا ما في إنترنت
  on OfflineException {
    final cache = await local.getCacheUsers(page);

    if (cache.isNotEmpty) {
      /// 🔥 رجّع الكاش بدل error
      return Right(cache);
    }

    return Left(
      OfflineFailure(
        errorModel: ErrorModel(
          statusCode: 0,
          message: "لا يوجد اتصال بالإنترنت",
        ),
      ),
    );
  }

  /// ❌ أي خطأ غير متوقع
  catch (e) {
    final cache = await local.getCacheUsers(page);

    if (cache.isNotEmpty) {
      return Right(cache);
    }

    return Left(
      ServerFailure(
        errorModel: ErrorModel(
          statusCode: 500,
          message: e.toString(),
        ),
      ),
    );
  }
}
 */
