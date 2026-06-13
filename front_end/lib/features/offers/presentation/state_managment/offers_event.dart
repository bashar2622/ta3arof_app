part of 'offers_bloc.dart';

abstract class OffersEvent extends Equatable {
  const OffersEvent();

  @override
  List<Object> get props => [];
}

class GetOffersEvent extends OffersEvent {}

class ClaimOfferEvent extends OffersEvent {
  final int id;
  const ClaimOfferEvent({required this.id});
}
