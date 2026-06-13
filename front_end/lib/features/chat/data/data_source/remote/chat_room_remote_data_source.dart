import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';

abstract class ChatRoomRemoteDataSource {
  Future<ChatResponseModel> getMessages({required int receiverId});
  Future<MessagesModel> sendMessages({
    required int receiverId,
    required String text,
  });
}

class ChatRoomRemoteDataSourceImpl extends ChatRoomRemoteDataSource {
  final ApiConsumer apiConsumer;
  ChatRoomRemoteDataSourceImpl(this.apiConsumer);
  @override
  Future<ChatResponseModel> getMessages({
    int page = 1,
    required int receiverId,
  }) async {
    final id = sl<SharedPreferenceStorage>().sharedPreferences.getInt(
      'user_id',
    );
    final response = await apiConsumer.get(
      '${EndPoint.getChatMessages}$receiverId',
      queryParameters: {'page': page},
    );
    Logger().i(response);
    final data = ChatResponseModel.fromJson(response, id!);
    return data;
  }

  @override
  Future<MessagesModel> sendMessages({
    required int receiverId,
    required String text,
  }) async {
    final id = sl<SharedPreferenceStorage>().sharedPreferences.getInt(
      'user_id',
    );
    final response = await apiConsumer.post(
      EndPoint.sendMessage,
      data: {'receiver_id': receiverId, 'message': text},
    );
    return MessagesModel.fromJson(response, id!);
  }
}
