import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/interests_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/flow_mandatory_data.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/domain/entity/location_entity.dart';

abstract class FlowMandatoryDataSources {
  Future<ApiResponse<ProfileModel>> storage1Step(FlowMandatoryEntity data);
  Future<ApiResponse<ProfileModel>> storage2Step(FlowMandatoryEntity data);
  Future<ApiResponse<dynamic>> storage3Step(FlowMandatoryEntity data);
  Future<ApiResponse<ProfileModel>> locationStore(LocationEntity data);
  Future<ApiResponse<InterestsModel>> loadInerests();
}

class FlowMandatoryDataSourcesImpl extends FlowMandatoryDataSources {
  final ApiConsumer apiConsumer;

  FlowMandatoryDataSourcesImpl(this.apiConsumer);

  @override
  Future<ApiResponse<ProfileModel>> storage1Step(
    FlowMandatoryEntity data,
  ) async {
    final response = await apiConsumer.patch(
      EndPoint.profile,
      data: {
        'name': data.name,
        'gender': data.gender,
        'birthdate': data.birthdate.toIso8601String(),
      },
    );
    return ApiResponse.fromJson(
      response,
      (json) => ProfileModel.fromMap(json as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResponse<ProfileModel>> storage2Step(
    FlowMandatoryEntity data,
  ) async {
    final response = await apiConsumer.patch(
      EndPoint.profile,
      filePaths: [data.avatar!.path.toString()],
      filename: 'avatar',
      data: {'bio': data.bio},
    );
    final parsed = ApiResponse.fromJson(
      response,
      (json) => ProfileModel.fromMap(json as Map<String, dynamic>),
    );

    return parsed;
  }

  @override
  Future<ApiResponse<dynamic>> storage3Step(FlowMandatoryEntity data) async {
    final response = await apiConsumer.post(
      EndPoint.storeUserInterests,
      data: {'interest_ids': data.interests},
    );
    final parsed = ApiResponse.fromJson(response, (p0) {});
    return parsed;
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
  Future<ApiResponse<ProfileModel>> locationStore(LocationEntity entity) async {
    final data = {
      'country': entity.country,
      'country_code': entity.countryCode,
      'city': entity.city,
      'long': entity.long,
      'lat': entity.lat,
    };
    final response = await apiConsumer.patch(EndPoint.profile, data: data);
    final parsed = ApiResponse.fromJson(
      response,
      (json) => ProfileModel.fromMap(json as Map<String, dynamic>),
    );
    return (parsed);
  }
}
