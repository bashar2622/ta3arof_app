import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';
import 'package:ta3arof/features/chat/domain/repository/chat_room_repository.dart';

class GetMyMessagesUsecase {
  final ChatRoomRepository repo;

  GetMyMessagesUsecase({required this.repo});

  Future<Either<Failure, ChatPaginationData>> getMyMessage({
    required int recevier,
  }) async {
    return await repo.getMessages(receiver: recevier);
  }
}
