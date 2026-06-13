import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/add_freind/data/data_source/remote/search_user_data_source.dart';
import 'package:ta3arof/features/add_freind/domain/repository/search_user_repository.dart';

class SearchUserRepositoryImpl extends SearchUserRepository {
  final SearchUserDataSource searchUserDataSource;

  SearchUserRepositoryImpl(this.searchUserDataSource);

  @override
  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> searchUser(
    String identifier,
  ) async {
    try {
      final response = await searchUserDataSource.searchUser(identifier);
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
