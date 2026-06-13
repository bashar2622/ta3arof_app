import 'package:dartz/dartz.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';
import 'package:ta3arof/features/offers/data/repository/offers_repository_impl.dart';

class ClaimOfferUseCase {
  final OffersRepository repository;
  ClaimOfferUseCase(this.repository);

  Future<Either<Failure, dynamic>> call(int id) async {
    return await repository.claimOffers(id);
  }
}
