import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';
import 'package:ta3arof/features/offers/data/repository/offers_repository_impl.dart';

class GetOffersUseCase {
  final OffersRepository repository;
  GetOffersUseCase(this.repository);

  Future<Either<Failure, OfferResponse>> call() async {
    return await repository.getOffers();
  }
}
