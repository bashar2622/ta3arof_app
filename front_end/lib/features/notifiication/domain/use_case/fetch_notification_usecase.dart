import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';
import 'package:ta3arof/features/notifiication/domain/repository/notification_repository.dart';

class FetchNotificationUsecase {
  final NotificationRepository repo;

  FetchNotificationUsecase({required this.repo});

  Future<Either<Failure, NotificationPagination>> getNotifi({
    required int page,
  }) async {
    return await repo.getNotifications(page);
  }
}
