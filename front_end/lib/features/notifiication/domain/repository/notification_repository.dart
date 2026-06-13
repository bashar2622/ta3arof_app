import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';

abstract class NotificationRepository {
  Future<Either<Failure, NotificationPagination>> getNotifications(int page);
}
