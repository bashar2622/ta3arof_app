part of 'store_bloc.dart';

abstract class StoreEvent extends Equatable {
  const StoreEvent();
  @override
  List<Object?> get props => [];
}

// جلب البيانات عند فتح الصفحة
class GetStoreDataEvent extends StoreEvent {}

// شراء عملات (إرسال الإيصال)
class PurchaseCoinsEvent extends StoreEvent {
  final StoreEntity data;
  const PurchaseCoinsEvent({required this.data});

  @override
  List<Object?> get props => [data];
}

class ChangeCoinsCounter extends StoreEvent {}

// شراء عملات (إرسال الإيصال)
class ExchangePointsEvent extends StoreEvent {
  final int id;
  const ExchangePointsEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class ExchangePrizeEvent extends StoreEvent {
  final int id;
  const ExchangePrizeEvent({required this.id});

  @override
  List<Object?> get props => [id];
}
