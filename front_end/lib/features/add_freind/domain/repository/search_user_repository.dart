import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';

abstract class SearchUserRepository {
  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> searchUser(
    String identifier,
  );
}
