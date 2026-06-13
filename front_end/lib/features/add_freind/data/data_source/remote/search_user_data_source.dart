import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';

abstract class SearchUserDataSource {
  Future<ApiResponse<UserAllDetailsModel>> searchUser(String identifier);
}

class SearchUserDataSourceImpl extends SearchUserDataSource {
  final ApiConsumer apiConsumer;
  SearchUserDataSourceImpl(this.apiConsumer);
  @override
  Future<ApiResponse<UserAllDetailsModel>> searchUser(String identifier) async {
    final response = await apiConsumer.get(
      EndPoint.searchForUserProfile,
      queryParameters: {'identifier': identifier},
    );
    return ApiResponse.fromJson(
      response,
      (json) => UserAllDetailsModel.fromJson(json),
    );
  }
}
