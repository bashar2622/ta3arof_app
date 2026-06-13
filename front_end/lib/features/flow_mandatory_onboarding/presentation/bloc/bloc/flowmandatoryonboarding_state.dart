part of 'flowmandatoryonboarding_bloc.dart';

class FlowmandatoryonboardingState extends Equatable {
  final FlowMandatoryEntity data;

  /// Interests
  final List<InterestsModelData> availableInterests;
  final bool isLoadingInterests;
  final bool isSubmittingInterests;
  final bool failureLoadIntersts;

  /// Global
  final bool isSubmittingStep;
  final int currentStep;
  final String? error;

  const FlowmandatoryonboardingState({
    this.failureLoadIntersts = false,
    required this.data,
    this.availableInterests = const [],
    this.isLoadingInterests = false,
    this.isSubmittingInterests = false,
    this.isSubmittingStep = false,
    this.currentStep = 0,
    this.error,
  });

  FlowmandatoryonboardingState copyWith({
    FlowMandatoryEntity? data,
    List<InterestsModelData>? availableInterests,
    bool? isLoadingInterests,
    bool? isSubmittingInterests,
    bool? isSubmittingStep,
    int? currentStep,
    bool? failureLoadIntersts,
    String? error,
  }) {
    return FlowmandatoryonboardingState(
      data: data ?? this.data,
      failureLoadIntersts: failureLoadIntersts ?? this.failureLoadIntersts,
      availableInterests: availableInterests ?? this.availableInterests,
      isLoadingInterests: isLoadingInterests ?? this.isLoadingInterests,
      isSubmittingInterests:
          isSubmittingInterests ?? this.isSubmittingInterests,
      isSubmittingStep: isSubmittingStep ?? this.isSubmittingStep,
      currentStep: currentStep ?? this.currentStep,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    data,
    availableInterests,
    isLoadingInterests,
    isSubmittingInterests,
    isSubmittingStep,
    currentStep,
    error,
  ];
}
