part of 'store_bloc.dart';

enum StoreStatus { initial, loading, success, failure }

enum PurchaseStatus { initial, loading, success, failure }

enum ExchangeStatus { initial, loading, success, failure }

class StoreState extends Equatable {
  final StoreStatus status;
  final bool isLoading;
  final PurchaseStatus purchaseStatus;
  final StoreResponse? storeData;
  final PurchaseModel? purchaseResponse;
  final String? errorMessage;
  final ExchangeStatus? exchangeStatus;
  final PrizeModel? prize;
  const StoreState({
    this.prize,
    this.isLoading = false,
    this.exchangeStatus = ExchangeStatus.initial,
    this.status = StoreStatus.initial,
    this.purchaseStatus = PurchaseStatus.initial,
    this.storeData,
    this.errorMessage,
    this.purchaseResponse,
  });

  StoreState copyWith({
    StoreStatus? status,
    PurchaseStatus? purchaseStatus,
    StoreResponse? storeData,
    String? errorMessage,
    PurchaseModel? purchaseResponse,
    bool? isLoading,
    ExchangeStatus? exchangeStatus,
    PrizeModel? prize,
  }) {
    return StoreState(
      prize: prize ?? this.prize,
      isLoading: isLoading ?? this.isLoading,
      exchangeStatus: exchangeStatus ?? this.exchangeStatus,
      purchaseResponse: purchaseResponse ?? this.purchaseResponse,
      status: status ?? this.status,
      purchaseStatus: purchaseStatus ?? this.purchaseStatus,
      storeData: storeData ?? this.storeData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    purchaseStatus,
    storeData,
    errorMessage,
    isLoading,
  ];
}
