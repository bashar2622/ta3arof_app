import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/domain/entities/profile_update_entity.dart';

abstract class ProfileRemoteDateSources {
  Future<ApiResponse<ProfileModel>> updateProfile(
    ProfileUpdateEntity profileData,
  );
  Future<ApiResponse<InterestsModel>> loadInerests();
  Future<ApiResponse<dynamic>> updateInterests(List<int> data);

  Future<ApiResponse<UserAllDetailsModel>> getProfileData();
}

class ProfileRemoteDateSourcesImpl extends ProfileRemoteDateSources {
  final ApiConsumer apiConsumer;
  ProfileRemoteDateSourcesImpl(this.apiConsumer);
  @override
  Future<ApiResponse<UserAllDetailsModel>> getProfileData() async {
    final response = await apiConsumer.get(EndPoint.getAllUserDetails);
    Logger().i(response);

    return ApiResponse.fromJson(
      response,
      (json) => UserAllDetailsModel.fromJson(json),
    );
  }

  @override
  Future<ApiResponse<ProfileModel>> updateProfile(
    ProfileUpdateEntity profileData,
  ) async {
    // final data = {
    //   'name': profileData.name,
    //   'gender': profileData.gender,
    //   'birthdate': profileData.birthdate,
    //   //'avatar': profileData.birthdate,
    //   'bio': profileData.bio,
    // };
    final response = await apiConsumer.patch(EndPoint.profile, data: {});
    final parsed = ApiResponse.fromJson(
      response,
      (json) => ProfileModel.fromMap(json as Map<String, dynamic>),
    );
    return (parsed);
  }

  @override
  Future<ApiResponse<InterestsModel>> loadInerests() async {
    final response = await apiConsumer.get(EndPoint.interests);
    final parsed = ApiResponse.fromJson(
      response,
      (json) => InterestsModel.fromJson(json as Map<String, dynamic>),
    );
    return (parsed);
  }

  @override
  Future<ApiResponse> updateInterests(List<int> data) async {
    final response = await apiConsumer.post(
      EndPoint.storeUserInterests,
      data: {'interest_ids': data},
    );
    final parsed = ApiResponse.fromJson(response, (p0) {});
    return parsed;
  }
}
