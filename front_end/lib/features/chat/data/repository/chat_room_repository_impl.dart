import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/chat/data/data_source/remote/chat_room_remote_data_source.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';
import 'package:ta3arof/features/chat/domain/repository/chat_room_repository.dart';

class ChatRoomRepositoryImpl extends ChatRoomRepository {
  final ChatRoomRemoteDataSource dataSource;
  ChatRoomRepositoryImpl(this.dataSource);
  @override
  Future<Either<Failure, ChatPaginationData>> getMessages({
    required int receiver,
  }) async {
    try {
      final response = await dataSource.getMessages(receiverId: receiver);
      return Right(response.paginationData!);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, MessagesModel>> sendMessage({
    required int receiver,
    required String text,
  }) async {
    try {
      final response = await dataSource.sendMessages(
        receiverId: receiver,
        text: text,
      );
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } on OfflineException catch (e) {
      return Left(ServerFailure(errorModel: e.errorModel));
    } catch (e) {
      return Left(
        ServerFailure(
          errorModel: ErrorModel(
            statusCode: 500,
            message: "$eحدث خطأ غير متوقع، حاول لاحقاً",
          ),
        ),
      );
    }
  }
}
