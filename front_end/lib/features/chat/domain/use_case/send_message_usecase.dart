import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';
import 'package:ta3arof/features/chat/domain/repository/chat_room_repository.dart';

class SendMessageUsecase {
  final ChatRoomRepository repo;

  SendMessageUsecase({required this.repo});

  Future<Either<Failure, MessagesModel>> sendMessage({
    required int receiver,
    required String text,
  }) async {
    return await repo.sendMessage(receiver: receiver, text: text);
  }
}
