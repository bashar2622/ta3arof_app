import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';
import 'package:ta3arof/features/store/domain/use_case/exchange_points.dart';
import 'package:ta3arof/features/store/domain/use_case/get_store_use_case.dart';
import 'package:ta3arof/features/store/domain/use_case/prize_exchange_use_case.dart';
import 'package:ta3arof/features/store/domain/use_case/purchase_coins_use_case.dart';
import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';

part 'store_event.dart';
part 'store_state.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final GetStoreUseCase getStoreUseCase;
  final ExchangePointsUsecase exchangePointsUsecase;
  final PurchaseCoinsUseCase purchaseCoinsUseCase;
  final PrizeExchangeUseCase prizeExchangeUseCase;

  StoreBloc({
    required this.getStoreUseCase,
    required this.purchaseCoinsUseCase,
    required this.exchangePointsUsecase,
    required this.prizeExchangeUseCase,
  }) : super(const StoreState()) {
    /// 1. حدث تبديل النقاط
    on<ExchangePointsEvent>((event, emit) async {
      // Reset: تصفير حالة التبديل والخطأ قبل البدء
      emit(
        state.copyWith(
          isLoading: true,
          exchangeStatus: ExchangeStatus.initial,
          purchaseStatus: PurchaseStatus.initial,
          errorMessage: null,
        ),
      );

      final result = await exchangePointsUsecase.call(event.id);

      result.fold(
        (failure) {
          Logger().e("Exchange Error: ${failure.message}");
          emit(
            state.copyWith(
              exchangeStatus: ExchangeStatus.failure,
              errorMessage: failure.message,
              purchaseStatus: PurchaseStatus.initial,

              isLoading: false,
            ),
          );
        },
        (data) {
          Logger().i("Exchange Success");
          emit(
            state.copyWith(
              purchaseStatus: PurchaseStatus.initial,

              exchangeStatus: ExchangeStatus.success,
              isLoading: false,
            ),
          );
        },
      );
    });
    on<ExchangePrizeEvent>((event, emit) async {
      // Reset: تصفير حالة التبديل والخطأ قبل البدء
      emit(
        state.copyWith(
          isLoading: true,
          exchangeStatus: ExchangeStatus.initial,
          purchaseStatus: PurchaseStatus.initial,
          errorMessage: null,
        ),
      );

      final result = await prizeExchangeUseCase.call(event.id);

      result.fold(
        (failure) {
          Logger().e("Exchange Error: ${failure.message}");
          emit(
            state.copyWith(
              exchangeStatus: ExchangeStatus.failure,
              errorMessage: failure.message,
              purchaseStatus: PurchaseStatus.initial,
              isLoading: false,
            ),
          );
        },
        (data) {
          Logger().i("Exchange Success");
          emit(
            state.copyWith(
              purchaseStatus: PurchaseStatus.initial,
              exchangeStatus: ExchangeStatus.success,
              isLoading: false,
              prize: data.prize,
            ),
          );
        },
      );
    });
    on<ChangeCoinsCounter>((event, emit) async {
      final result = await getStoreUseCase.call();
      result.fold((l) {}, (r) {
        emit(
          state.copyWith(
            storeData: StoreResponse(
              prizes: state.storeData!.prizes,
              wallet: Wallet(
                isWalletFrozen: state.storeData!.wallet!.isWalletFrozen,
                id: state.storeData!.wallet!.id,
                userId: state.storeData!.wallet!.userId,
                coins: r.data!.wallet!.coins,
                points: state.storeData!.wallet!.points,
              ),
              coinsPlans: state.storeData!.coinsPlans,
              pointPlans: state.storeData!.pointPlans,
            ),
            errorMessage: null,
          ),
        );
      });
    });

    /// 2. حدث جلب بيانات المتجر
    on<GetStoreDataEvent>((event, emit) async {
      // Reset: نعود لحالة التحميل وتصفير الأخطاء السابقة
      emit(
        state.copyWith(
          isLoading: true,
          status: StoreStatus.initial,
          errorMessage: null,
        ),
      );

      final result = await getStoreUseCase.call();

      result.fold(
        (failure) => emit(
          state.copyWith(
            status: StoreStatus.failure,
            errorMessage: failure.message,
            exchangeStatus: ExchangeStatus.initial,
            purchaseStatus: PurchaseStatus.initial,
            isLoading: false,
          ),
        ),
        (data) => emit(
          state.copyWith(
            exchangeStatus: ExchangeStatus.initial,
            purchaseStatus: PurchaseStatus.initial,
            status: StoreStatus.success,
            storeData: data.data,
            isLoading: false,
          ),
        ),
      );
    });

    /// 3. حدث شراء العملات (رفع الإيصال)
    on<PurchaseCoinsEvent>((event, emit) async {
      // Reset: تصفير حالة الشراء والخطأ لضمان استجابة الـ Listener للجديد فقط
      emit(
        state.copyWith(
          isLoading: true,
          purchaseStatus: PurchaseStatus.initial,
          errorMessage: null,
        ),
      );

      final result = await purchaseCoinsUseCase.call(
        StoreEntity(
          event.data.reciptImage,
          planId: event.data.planId,
          method: 'manual',
        ),
      );

      result.fold(
        (failure) {
          Logger().e("Purchase Error: ${failure.message}");
          emit(
            state.copyWith(
              purchaseStatus: PurchaseStatus.failure,
              exchangeStatus: ExchangeStatus.initial,
              errorMessage: failure.message,
              isLoading: false,
            ),
          );
        },
        (data) {
          Logger().i("Purchase Request Sent Successfully");
          emit(
            state.copyWith(
              purchaseStatus: PurchaseStatus.success,
              exchangeStatus: ExchangeStatus.initial,
              isLoading: false,
            ),
          );
        },
      );
    });
  }
}
