import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';
import 'package:ta3arof/features/offers/domain/use_case/claim_offer_use_case.dart';
import 'package:ta3arof/features/offers/domain/use_case/get_offers_use_case.dart';

part 'offers_event.dart';
part 'offers_state.dart';

class OffersBloc extends Bloc<OffersEvent, OffersState> {
  final GetOffersUseCase offerUseCase;
  final ClaimOfferUseCase claimOfferUseCase;
  OffersBloc({required this.offerUseCase, required this.claimOfferUseCase})
    : super(OffersState()) {
    on<GetOffersEvent>((event, emit) async {
      emit(state.copyWith(offersStatus: OffersStatus.loading));
      final result = await offerUseCase.call();
      result.fold(
        (l) {
          Logger().i(l.message);
          emit(
            state.copyWith(
              offersStatus: OffersStatus.failure,
              failure: l.message,
            ),
          );
        },
        (r) {
          emit(state.copyWith(offersStatus: OffersStatus.success, offer: r));
        },
      );
    });
    on<ClaimOfferEvent>((event, emit) async {
      emit(state.copyWith(claimOfferStatus: ClaimOfferStatus.loading));
      final result = await claimOfferUseCase.call(event.id);
      result.fold(
        (l) {
          Logger().i(l.message);
          emit(
            state.copyWith(
              claimOfferStatus: ClaimOfferStatus.failure,
              failure: l.message,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              claimOfferStatus: ClaimOfferStatus.success,
              offersStatus: OffersStatus.success,
            ),
          );
        },
      );
    });
  }
}
