import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';

abstract class NotificationDataSource {
  Future<ApiResponse<NotificationPagination>> getNotifications({int page});
}

class NotificationDataSourceImpl extends NotificationDataSource {
  final ApiConsumer apiConsumer;
  NotificationDataSourceImpl(this.apiConsumer);
  @override
  Future<ApiResponse<NotificationPagination>> getNotifications({
    int page = 1,
  }) async {
    final response = await apiConsumer.get(
      EndPoint.userNotification,
      queryParameters: {"page": page},
    );
    Logger().i(response);

    final data = ApiResponse<NotificationPagination>.fromJson(
      response,
      (json) => NotificationPagination.fromJson(json),
    );
    return data;
  }
}
