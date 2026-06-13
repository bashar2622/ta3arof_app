import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/add_freind/domain/repository/search_user_repository.dart';

class SearchUserUsecase {
  final SearchUserRepository searchUserRepository;
  SearchUserUsecase({required this.searchUserRepository});

  Future<Either<Failure, ApiResponse<UserAllDetailsModel>>> call(
    String identifier,
  ) async {
    return await searchUserRepository.searchUser(identifier);
  }
}
