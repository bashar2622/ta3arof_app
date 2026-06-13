import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:dartz/dartz.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, HomeModel>> getAllUsers();

  Future<Either<Failure, ApiResponse<HomeModel>>> getNearbyUsers();
}
