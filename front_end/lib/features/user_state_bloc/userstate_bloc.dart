import 'package:bloc/bloc.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/user_state_bloc/model/user_state_data.dart';
part 'userstate_event.dart';
part 'userstate_state.dart';

class UserstateBloc extends Bloc<UserEvent, UserState> {
  final SharedPreferenceStorage storage;
  final ApiConsumer api;
  UserstateBloc(this.storage, this.api) : super(UserState()) {
    // معالجة قراءة البيانات عند فتح التطبيق
    on<LoadUserLocalData>((event, emit) {
      emit(
        state.copyWith(
          id: storage.sharedPreferences.getInt('user_id'),
          name: storage.sharedPreferences.getString('name'),
          avatar: storage.sharedPreferences.getString('avatar'),
          isVip: storage.sharedPreferences.getBool('is_vip'),
          isStealth: storage.sharedPreferences.getBool('is_stealth'),
          canSeeLikes: storage.sharedPreferences.getBool('is_can_see_likes'),
          points: storage.sharedPreferences.getInt('points'),
          coins: storage.sharedPreferences.getInt('coins'),
          serverTime: sl<SharedPreferenceStorage>().serverTime,
        ),
      );
    });

    // معالجة التحديث
    on<UpdateUserStats>((event, emit) {
      emit(event.newUserState);
    });
    on<GetuserData>((event, emit) async {
      Logger().i('user state---------------------------------');
      final response = await api.get('${EndPoint.profile}${state.id}');
      try {
        final data = ApiResponse.fromJson(
          response,
          (json) => UserStateData.fromJson(json as Map<String, dynamic>),
        );
        Logger().i(data.data!.serverTime);
        final profile = data.data!;
        sl<SharedPreferenceStorage>().saveProfileData(
          id: sl<SharedPreferenceStorage>().sharedPreferences.getInt(
            'user_id',
          )!,
          avatar: profile.avatar,
          name: profile.name,

          bio: profile.bio,
          gender: profile.gender,
          age: sl<SharedPreferenceStorage>().sharedPreferences
              .getString('age')
              .toString(),
          isVip: profile.isVip,
          serverTime: data.data!.serverTime,
          isBoosted: profile.isBoosted,
          isStealth: profile.isStealth,
          canSeeLikes: profile.canSeeLikes,
          points: profile.points,
          coins: profile.coins,
        );

        emit(
          state.copyWith(
            id: storage.sharedPreferences.getInt('user_id'),
            name: storage.sharedPreferences.getString('name'),
            avatar: storage.sharedPreferences.getString('avatar'),
            isVip: storage.sharedPreferences.getBool('is_vip'),
            isStealth: storage.sharedPreferences.getBool('is_stealth'),
            canSeeLikes: storage.sharedPreferences.getBool('is_can_see_likes'),
            points: storage.sharedPreferences.getInt('points'),
            coins: storage.sharedPreferences.getInt('coins'),
            vipUntil: data.data!.vipReminingUntil,
            serverTime: data.data!.serverTime,
            isBoosted: data.data!.isBoosted,
          ),
        );
        Logger().i(data);
      } catch (e, stackTrace) {
        Logger().e("Error in GetuserData: $e", stackTrace: stackTrace);
      }
    });
  }
}
