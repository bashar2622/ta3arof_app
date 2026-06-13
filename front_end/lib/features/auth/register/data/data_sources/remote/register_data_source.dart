import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';

abstract class RegisterDataSource {
  Future<ApiResponse<UserModel>> register(RegisterEntity registerEntity);
}

class RegisterDataSourceImpl extends RegisterDataSource {
  final ApiConsumer apiConsumer;

  RegisterDataSourceImpl(this.apiConsumer);

  @override
  Future<ApiResponse<UserModel>> register(RegisterEntity registerEntity) async {
    final response = await apiConsumer.post(
      EndPoint.register,
      data: {
        'email': registerEntity.email,
        'password': registerEntity.password,
      },
    );
    Logger().i(response);
    return ApiResponse<UserModel>.fromJson(
      response,
      (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
