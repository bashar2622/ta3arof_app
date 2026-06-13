import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/notifiication/data/data_source/locale/notification_local_data_source.dart';

import 'package:ta3arof/features/notifiication/data/data_source/remote/notification_data_source.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';
import 'package:ta3arof/features/notifiication/domain/repository/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationDataSource remote;
  final NotificationLocalDataSource local;

  NotificationRepositoryImpl(this.remote, this.local);

  @override
  Future<Either<Failure, NotificationPagination>> getNotifications(
    int page,
  ) async {
    try {
      /// 🔥 حاول تجيب من السيرفر
      final response = await remote.getNotifications(page: page);

      final data = response.data!;

      /// ✅ خزّن الكاش لكل page
      await local.cacheNotifications(page, data.notifications);

      return Right(data);
    } on ServerException catch (e) {
      /// 🔥 fallback للكاش
      final cached = await local.getCachedNotifications(page);

      if (cached.isNotEmpty) {
        return Right(
          NotificationPagination(
            notifications: cached,
            currentPage: page,
            lastPage: page,
          ),
        );
      }

      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException {
      /// 🔥 offline mode
      final cached = await local.getCachedNotifications(page);

      if (cached.isNotEmpty) {
        return Right(
          NotificationPagination(
            notifications: cached,
            currentPage: page,
            lastPage: page,
          ),
        );
      }

      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 0,
            message: "لا يوجد اتصال بالانترنت",
          ),
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(statusCode: 500, message: "حدث خطأ غير متوقع"),
        ),
      );
    }
  }
}
