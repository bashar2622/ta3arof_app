part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class FetchProfileEvent extends ProfileEvent {}

class FetchInterestsEvent extends ProfileEvent {}

class UpdatePersonalInfoEvent extends ProfileEvent {
  final ProfileUpdateEntity updatedProfile;
  const UpdatePersonalInfoEvent(this.updatedProfile);
}

class UpdateInterestsEvent extends ProfileEvent {
  final List<int> interests;
  const UpdateInterestsEvent(this.interests);
}
