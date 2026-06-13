import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/chat/data/model/user_chat_model.dart';

abstract class UserChatsRepository {
  Future<Either<Failure, ApiResponse<List<UserChatModel>>>> getMyChats();
}
