import 'dart:async';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_get_interests.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_location_step_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step1_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step2_usecase.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/usecases/flow_mandatory_submit_step3_usecase.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';

part 'flowmandatoryonboarding_event.dart';
part 'flowmandatoryonboarding_state.dart';

class FlowmandatoryonboardingBloc
    extends Bloc<FlowmandatoryonboardingEvent, FlowmandatoryonboardingState> {
  final FlowMandatorySubmitStep1Usecase submitStep1Usecase;
  final FlowMandatorySubmitStep2Usecase submitStep2Usecase;
  final FlowMandatorySubmitStep3Usecase submitStep3Usecase;
  final FlowMandatoryGetInterestsUsecase getInterestsUsecase;
  final FlowMandatoryLocationStepUsecase submitLocationStep;
  final AuthBloc authBloc;

  FlowmandatoryonboardingBloc(
    this.submitLocationStep,
    this.submitStep1Usecase,
    this.getInterestsUsecase,
    this.submitStep2Usecase,
    this.submitStep3Usecase, {
    required this.authBloc,
  }) : super(FlowmandatoryonboardingState(data: FlowMandatoryEntity())) {
    on<SubmitStep1Event>(_submitStep1);
    on<SubmitStep2Event>(_submitStep2);
    on<LoadInterestsEvent>(_loadInterests);
    on<UpdateSelectedInterestsEvent>(_updateSelectedInterests);
    on<SubmitStep3Event>(_submitStep3);
    on<SubmitLocationEvent>(_submitLocation);
  }

  /// STEP 1
  Future<void> _submitStep1(
    SubmitStep1Event event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) async {
    emit(state.copyWith(isSubmittingStep: true, error: null));
    final result = await submitStep1Usecase(
      FlowMandatoryEntity(
        name: event.name,
        gender: event.gender,
        birthdate: event.birthdate,
      ),
    );
    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        } else {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        }
      },
      (_) {
        authBloc.add(AuthEvent.updateProfileStep(newStep: 1));
        emit(
          state.copyWith(
            isSubmittingStep: false,
            currentStep: 1,
            data: state.data.copyWith(
              name: event.name,
              gender: event.gender,
              birthdate: event.birthdate,
            ),
          ),
        );
      },
    );
  }

  /// STEP 2
  Future<void> _submitStep2(
    SubmitStep2Event event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) async {
    emit(state.copyWith(isSubmittingStep: true, error: null));

    final result = await submitStep2Usecase(
      FlowMandatoryEntity(bio: event.bio, avatar: event.avatar),
    );

    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        } else {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        }
      },
      (_) {
        authBloc.add(AuthEvent.updateProfileStep(newStep: 2));
        emit(
          state.copyWith(
            isSubmittingStep: false,
            currentStep: 2,
            data: state.data.copyWith(bio: event.bio, avatar: event.avatar),
          ),
        );
      },
    );
  }

  /// STEP 3 – LOAD INTERESTS
  Future<void> _loadInterests(
    LoadInterestsEvent event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoadingInterests: true,
        error: null,
        failureLoadIntersts: false,
      ),
    );

    final result = await getInterestsUsecase();

    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(
            state.copyWith(
              isLoadingInterests: false,
              failureLoadIntersts: true,
              error: failure.message,
            ),
          );
        } else {
          emit(
            state.copyWith(
              isLoadingInterests: false,
              failureLoadIntersts: true,
              error: failure.message,
            ),
          );
        }
      },
      (r) => emit(
        state.copyWith(
          isLoadingInterests: false,
          failureLoadIntersts: false,
          availableInterests: r.data?.data ?? [],
        ),
      ),
    );
  }

  /// STEP 3 – UPDATE SELECTED INTERESTS
  void _updateSelectedInterests(
    UpdateSelectedInterestsEvent event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) {
    emit(
      state.copyWith(
        data: state.data.copyWith(interests: event.interests),
        error: null,
      ),
    );
  }

  /// STEP 3 – SUBMIT INTERESTS
  Future<void> _submitStep3(
    SubmitStep3Event event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) async {
    if (state.data.interests.isEmpty) {
      emit(state.copyWith(error: 'اختر اهتمامًا واحدًا على الأقل'));
      return;
    }

    emit(state.copyWith(isSubmittingInterests: true, error: null));

    final result = await submitStep3Usecase(state.data);

    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(
            state.copyWith(
              isSubmittingInterests: false,
              error: failure.message,
            ),
          );
        } else {
          emit(
            state.copyWith(
              isSubmittingInterests: false,
              error: failure.message,
            ),
          );
        }
      },
      (_) {
        authBloc.add(AuthEvent.updateProfileStep(newStep: 3));
        return emit(
          state.copyWith(isSubmittingInterests: false, currentStep: 3),
        );
      },
    );
  }

  Future<void> _submitLocation(
    SubmitLocationEvent event,
    Emitter<FlowmandatoryonboardingState> emit,
  ) async {
    emit(state.copyWith(isSubmittingStep: true, error: null));

    final result = await submitLocationStep(
      LocationEntity(
        country: event.country,
        city: event.city,
        long: event.lat,
        lat: event.long,
        countryCode: event.countryCode,
      ),
    );
    result.fold(
      (failure) {
        if (failure is OfflineFailure) {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        } else {
          emit(state.copyWith(isSubmittingStep: false, error: failure.message));
        }
      },
      (_) {
        authBloc.add(AuthEvent.updateProfileStep(newStep: 4));
        emit(state.copyWith(isSubmittingStep: false, currentStep: 4));
      },
    );
  }
}
