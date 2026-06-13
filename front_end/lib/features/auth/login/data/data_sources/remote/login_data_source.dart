import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/user_model.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';

abstract class LoginDataSource {
  Future<ApiResponse<UserModel>> login(LoginEntity loginEntity);
}

class LoginDioDataSourceImpl extends LoginDataSource {
  final ApiConsumer apiConsumer;

  LoginDioDataSourceImpl(this.apiConsumer);

  @override
  Future<ApiResponse<UserModel>> login(LoginEntity loginEntity) async {
    //  try {
    final response = await apiConsumer.post(
      EndPoint.login,
      data: {'email': loginEntity.email, 'password': loginEntity.password},
    );

    // تأكد من أن الـ parsed يتم داخل try للامساك بأي خطأ في تحويل الـ JSON
    return ApiResponse.fromJson(
      response,
      (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
    // } catch (e) {
    //   // هنا نرمي Exception مخصص ليتم إمساكه في الـ Repository
    //   // يمكنك تمرير رسالة الخطأ القادمة من السيرفر إذا كان الـ ApiConsumer يوفرها
    //   throw ServerException(errorModel: ErrorModel.fromJson(e));
    // }
  }
}
