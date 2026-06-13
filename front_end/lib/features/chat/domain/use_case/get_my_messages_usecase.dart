import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/chat/data/model/user_chat_model.dart';
import 'package:ta3arof/features/chat/domain/repository/user_chats_repository.dart';

class GetMyChatsUsecase {
  final UserChatsRepository repo;

  GetMyChatsUsecase({required this.repo});

  Future<Either<Failure, ApiResponse<List<UserChatModel>>>> getMyChats() async {
    return await repo.getMyChats();
  }
}
