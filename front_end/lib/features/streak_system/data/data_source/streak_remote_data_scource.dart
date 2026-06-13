import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/streak_model.dart';

abstract class StreakRemoteDataSource {
  Future<StreakResponse> checkIn();
  Future<Map<String, dynamic>> getStreak();
}

class StreakRemoteDataSourceImpl implements StreakRemoteDataSource {
  final ApiConsumer api;
  StreakRemoteDataSourceImpl(this.api);

  @override
  Future<StreakResponse> checkIn() async {
    Logger().i("Final URL: ${EndPoint.checkInStreak}");
    final response = await api.post(
      EndPoint.checkInStreak,
      data: {'data': 'aaa'},
    );
    Logger().i(response);

    return StreakResponse.fromJson(response);
  }

  @override
  Future<Map<String, dynamic>> getStreak() async {
    Logger().i("Final URL: ${EndPoint.getStreak}");
    final response = await api.get(EndPoint.getStreak);
    Logger().i(response);
    return response;
  }
}
