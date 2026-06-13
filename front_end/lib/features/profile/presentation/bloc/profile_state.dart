part of 'profile_bloc.dart';

// abstract class ProfileState extends Equatable {
//   const ProfileState();

//   @override
//   List<Object> get props => [];
// }

// class ProfileInitial extends ProfileState {}

// class ProfileLoadingState extends ProfileState {}

// class ProfileSuccessState extends ProfileState {
//   final UserAllDetailsModel user; // فرضاً اسم الـ Entity عندك UserEntity
//   const ProfileSuccessState({required this.user});

//   @override
//   List<Object> get props => [user];
// }

// class ProfileFailure extends ProfileState {
//   final String message;
//   const ProfileFailure({required this.message});

//   @override
//   List<Object> get props => [message];
// }

// class ProfileUpdatedSuccess extends ProfileState {}

// class ProfileOfflineFailure extends ProfileState {}

enum ProfileStatus { initial, loading, success, failure }

enum UpdateStatus { initial, loading, success, failure }

enum InterestsStatus { initial, loading, success, failure }

enum UpdateInterstsStatus { initial, loading, success, failure }

class ProfileState extends Equatable {
  final UserAllDetailsModel profile;
  final ProfileStatus fetchStatus; // لجلب البيانات
  final UpdateStatus updateStatus; // لتحديث البيانات الشخصية
  final InterestsStatus interestsStatus;
  final UpdateInterstsStatus updateInterstsStatus;
  final String? errorMessage;
  final List<InterestsModelData>? availableInterests;

  const ProfileState({
    required this.profile,
    this.availableInterests,
    this.updateInterstsStatus = UpdateInterstsStatus.initial,
    this.fetchStatus = ProfileStatus.initial,
    this.updateStatus = UpdateStatus.initial,
    this.interestsStatus = InterestsStatus.initial,
    this.errorMessage,
  });

  // دالة الـ copyWith ضرورية جداً هون
  ProfileState copyWith({
    UserAllDetailsModel? profile,
    ProfileStatus? fetchStatus,
    UpdateStatus? updateStatus,
    InterestsStatus? interestsStatus,
    UpdateInterstsStatus? updateInterstsStatus,
    List<InterestsModelData>? availableInterests,

    String? errorMessage,
  }) {
    return ProfileState(
      availableInterests: availableInterests ?? this.availableInterests,
      updateInterstsStatus: updateInterstsStatus ?? this.updateInterstsStatus,
      profile: profile ?? this.profile,
      fetchStatus: fetchStatus ?? this.fetchStatus,
      updateStatus: updateStatus ?? this.updateStatus,
      interestsStatus: interestsStatus ?? this.interestsStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    profile,
    fetchStatus,
    updateStatus,
    updateInterstsStatus,
    availableInterests,
    interestsStatus,
    errorMessage,
  ];
}
