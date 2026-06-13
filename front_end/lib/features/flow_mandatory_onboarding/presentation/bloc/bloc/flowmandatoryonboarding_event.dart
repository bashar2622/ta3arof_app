part of 'flowmandatoryonboarding_bloc.dart';

abstract class FlowmandatoryonboardingEvent extends Equatable {
  const FlowmandatoryonboardingEvent();

  @override
  List<Object?> get props => [];
}

/// STEP 1
class SubmitStep1Event extends FlowmandatoryonboardingEvent {
  final String name;
  final String gender;
  final DateTime birthdate;

  const SubmitStep1Event({
    required this.name,
    required this.gender,
    required this.birthdate,
  });
}

class SubmitLocationEvent extends FlowmandatoryonboardingEvent {
  final String country;
  final String city;
  final String countryCode;
  final double long;
  final double lat;

  const SubmitLocationEvent({
    required this.country,
    required this.city,
    required this.countryCode,
    required this.long,
    required this.lat,
  });
}

/// STEP 2
class SubmitStep2Event extends FlowmandatoryonboardingEvent {
  final String bio;
  final File avatar;

  const SubmitStep2Event({required this.bio, required this.avatar});
}

/// STEP 3 – LOAD INTERESTS
class LoadInterestsEvent extends FlowmandatoryonboardingEvent {
  const LoadInterestsEvent();
}

/// STEP 3 – UPDATE SELECTED INTERESTS (UI يبعث القائمة كاملة)
class UpdateSelectedInterestsEvent extends FlowmandatoryonboardingEvent {
  final List<int> interests;

  const UpdateSelectedInterestsEvent(this.interests);

  @override
  List<Object?> get props => [interests];
}

/// STEP 3 – SUBMIT INTERESTS
class SubmitStep3Event extends FlowmandatoryonboardingEvent {
  const SubmitStep3Event();
}

class SubmiLocationEvent extends FlowmandatoryonboardingEvent {
  const SubmiLocationEvent();
}
