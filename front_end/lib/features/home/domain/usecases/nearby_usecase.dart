import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';
import 'package:ta3arof/features/home/domain/repository/home_repository.dart';

class NearbyUsecase {
  final HomeRepository homeRepository;

  NearbyUsecase({required this.homeRepository});

  Future<Either<Failure, ApiResponse<HomeModel>>> call() async {
    return await homeRepository.getNearbyUsers();
  }
}
