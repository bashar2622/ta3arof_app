import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/chat/data/model/user_chat_model.dart';

abstract class UserChatsRemoteDataSource {
  Future<ApiResponse<List<UserChatModel>>> getMyChats();
}

class UserChatsRemoteDataSourceImpl extends UserChatsRemoteDataSource {
  final ApiConsumer apiConsumer;
  UserChatsRemoteDataSourceImpl(this.apiConsumer);
  @override
  Future<ApiResponse<List<UserChatModel>>> getMyChats({int page = 1}) async {
    final response = await apiConsumer.get(EndPoint.userChats);

    final data = ApiResponse<List<UserChatModel>>.fromJson(
      response,
      (json) => (json as List).map((e) => UserChatModel.fromJson(e)).toList(),
    );

    return data;
  }
}
