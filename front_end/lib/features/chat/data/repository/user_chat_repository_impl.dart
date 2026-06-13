import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/features/chat/data/data_source/remote/user_chats_remote_data_source.dart';
import 'package:ta3arof/features/chat/data/model/user_chat_model.dart';
import 'package:ta3arof/features/chat/domain/repository/user_chats_repository.dart';

class UserChatRepositoryImpl extends UserChatsRepository {
  final UserChatsRemoteDataSource dataSource;

  UserChatRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, ApiResponse<List<UserChatModel>>>> getMyChats() async {
    try {
      final response = await dataSource.getMyChats();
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
