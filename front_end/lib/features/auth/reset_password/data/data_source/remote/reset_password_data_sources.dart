import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/auth/reset_password/domain/entitiy/reset_password_entitiy.dart';

abstract class ResetPasswordDataSources {
  Future<ApiResponse<dynamic>> sendOtp(ResetPasswordEntitiy data);
  Future<ApiResponse<dynamic>> verifyOtp(ResetPasswordEntitiy data);
  Future<ApiResponse<dynamic>> resetPassword(ResetPasswordEntitiy data);
}

class ResetPasswordDataSourcesImpl extends ResetPasswordDataSources {
  final ApiConsumer apiConsumer;
  ResetPasswordDataSourcesImpl({required this.apiConsumer});
  @override
  Future<ApiResponse> resetPassword(ResetPasswordEntitiy data) async {
    Logger().i({
      'email': data.email,
      'otp': data.otp,
      'password': data.password,
      'password_confirmation': data.password,
    });
    final response = await apiConsumer.post(
      EndPoint.resetPassword,
      data: {
        'email': data.email,
        'otp': data.otp,
        'password': data.password,
        'password_confirmation': data.password,
      },
    );
    return ApiResponse.fromJson(response, (p0) {});
  }

  @override
  Future<ApiResponse> sendOtp(ResetPasswordEntitiy data) async {
    final response = await apiConsumer.post(
      EndPoint.sendOtp,
      data: {'email': data.email},
    );
    return ApiResponse.fromJson(response, (p0) {});
  }

  @override
  Future<ApiResponse> verifyOtp(ResetPasswordEntitiy data) async {
    final response = await apiConsumer.post(
      EndPoint.verifyOtp,
      data: {'email': data.email, 'otp': data.otp},
    );

    return ApiResponse.fromJson(response, (p0) {});
  }
}
