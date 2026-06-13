import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';

abstract class ChatRoomRepository {
  Future<Either<Failure, ChatPaginationData>> getMessages({
    required int receiver,
  });
  Future<Either<Failure, MessagesModel>> sendMessage({
    required int receiver,
    required String text,
  });
}
