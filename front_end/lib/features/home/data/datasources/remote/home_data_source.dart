import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';

abstract class HomeDataSource {
  Future<HomeModel> getAllUsers();
  Future<ApiResponse<HomeModel>> getNearbyUsers();
}

class HomeDataSourceImpl extends HomeDataSource {
  final ApiConsumer apiConsumer;

  HomeDataSourceImpl(this.apiConsumer);

  @override
  Future<HomeModel> getAllUsers() async {
    final response = await apiConsumer.get(EndPoint.getAllUsers);
    Logger().i(response);
    return HomeModel.fromJson(response);
  }

  @override
  Future<ApiResponse<HomeModel>> getNearbyUsers() async {
    final response = await apiConsumer.get(
      EndPoint.getAllUsers,
      queryParameters: {'nearby': true},
    );
    Logger().i(response);
    return ApiResponse.fromJson(response, (json) => HomeModel.fromJson(json));
  }
}
