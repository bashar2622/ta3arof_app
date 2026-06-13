import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';
import 'package:ta3arof/features/profile/domain/usecase/interests_get_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/interests_update_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/profile_get_usecase.dart';
import 'package:ta3arof/features/profile/domain/usecase/profile_update_usecase.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileGetUsecase profileGetUsecase;
  final ProfileUpdateUsecase profileUpdateUsecase;
  final InterestsGetUsecase loadInterstsusecase;
  final InterestsUpdateUsecase interestsUpdateUsecase;
  ProfileBloc(
    this.interestsUpdateUsecase,
    this.profileGetUsecase,
    this.profileUpdateUsecase,
    this.loadInterstsusecase,
  ) : super(ProfileState(profile: UserAllDetailsModel.empty())) {
    on<FetchProfileEvent>((event, emit) async {
      emit(state.copyWith(fetchStatus: ProfileStatus.loading));
      final result = await profileGetUsecase.call();
      result.fold(
        (l) {
          return emit(
            state.copyWith(
              fetchStatus: ProfileStatus.failure,
              errorMessage: l.message.toString(),
            ),
          );
        },
        (user) {
          return emit(
            state.copyWith(
              fetchStatus: ProfileStatus.success,
              profile: user.data,
            ),
          );
        },
      );
    });

    on<UpdatePersonalInfoEvent>((event, emit) async {
      emit(state.copyWith(updateStatus: UpdateStatus.loading));
      final result = await profileUpdateUsecase(event.updatedProfile);

      result.fold(
        (l) {
          return emit(
            state.copyWith(
              updateStatus: UpdateStatus.failure,
              errorMessage: l.message.toString(),
            ),
          );
        },
        (user) {
          return emit(
            state.copyWith(
              updateStatus: UpdateStatus.success,
              // profile: user.data,
            ),
          );
        },
      );
    });

    on<FetchInterestsEvent>((event, emit) async {
      emit(state.copyWith(interestsStatus: InterestsStatus.loading));
      final result = await loadInterstsusecase.call();
      result.fold(
        (l) {
          return emit(
            state.copyWith(
              interestsStatus: InterestsStatus.failure,
              errorMessage: l.message.toString(),
            ),
          );
        },
        (data) {
          return emit(
            state.copyWith(
              interestsStatus: InterestsStatus.success,
              availableInterests: data.data!.data,
            ),
          );
        },
      );
    });
    on<UpdateInterestsEvent>((event, emit) async {
      emit(state.copyWith(updateInterstsStatus: UpdateInterstsStatus.loading));
      final result = await interestsUpdateUsecase.call(event.interests);
      result.fold(
        (l) {
          emit(
            state.copyWith(
              updateInterstsStatus: UpdateInterstsStatus.failure,
              errorMessage: l.message.toString(),
            ),
          );
          emit(
            state.copyWith(updateInterstsStatus: UpdateInterstsStatus.initial),
          );
        },
        (data) {
          emit(
            state.copyWith(updateInterstsStatus: UpdateInterstsStatus.success),
          );
          emit(
            state.copyWith(updateInterstsStatus: UpdateInterstsStatus.initial),
          );
        },
      );
    });
  }
}

// class ProfileBloc extends Bloc<ProfileEvent, ProfileState> 
// { final ProfileRepository repository; 
//  ProfileBloc(this.repository) :
//   super(ProfileState(profile: ProfileModel.empty())) { 

//    on<UpdatePersonalInfoEvent>((event, emit) 
//       async {  try 
//       { await repository.updateProfile(event.updatedProfile); //
//       } 
//       catch (e) { } }); 
//       on<UpdateInterestsEvent>((event, emit) async
//        { emit(state.copyWith(interestsStatus: InterestsStatus.loading)); try 
//        { final updatedProfile = await repository.updateInterests(event.interests);
//         emit(state.copyWith( interestsStatus: InterestsStatus.success, profile: updatedProfile )); } 
//       catch (e) { emit(state.copyWith(interestsStatus: InterestsStatus.failure, errorMessage: 
//      e.toString())); } }); } }