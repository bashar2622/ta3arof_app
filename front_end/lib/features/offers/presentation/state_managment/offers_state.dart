part of 'offers_bloc.dart';

enum OffersStatus { failure, success, initial, loading }

enum ClaimOfferStatus { failure, success, initial, loading }

class OffersState {
  final OffersStatus offersStatus;
  final ClaimOfferStatus claimOfferStatus;
  final String? failure;
  final OfferResponse? offer;

  OffersState({
    this.claimOfferStatus = ClaimOfferStatus.initial,
    this.offersStatus = OffersStatus.initial,
    this.failure = '',
    this.offer,
  });
  OffersState copyWith({
    OffersStatus? offersStatus,
    String? failure,
    OfferResponse? offer,
    ClaimOfferStatus? claimOfferStatus,
  }) {
    return OffersState(
      claimOfferStatus: claimOfferStatus ?? this.claimOfferStatus,
      offersStatus: offersStatus ?? this.offersStatus,
      failure: failure ?? this.failure,
      offer: offer ?? this.offer,
    );
  }
}
