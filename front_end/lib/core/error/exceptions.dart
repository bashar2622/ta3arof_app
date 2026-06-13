import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/data/models/error_model.dart';

class ServerException implements Exception {
  final ErrorModel errorModel;
  ServerException({required this.errorModel});
}

class OfflineException implements Exception {
  final ErrorModel errorModel;
  OfflineException({required this.errorModel});
}

void handleDioExceptions(DioException e) {
  final response = e.response;
  final data = response?.data;
  Logger().i("Dio Exception: ${e.message ?? 'No message'}");
  Logger().i("Response data: $data");
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      throw ServerException(
        errorModel: ErrorModel(message: 'انتهت مهلة الاتصال', statusCode: 504),
      );

    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      throw OfflineException(
        errorModel: ErrorModel(
          message: 'تحقق من الاتصال بالانترنت ',
          statusCode: 503,
        ),
      );

    case DioExceptionType.badResponse:
      throw ServerException(
        errorModel: data != null
            ? ErrorModel.fromJson(data)
            : ErrorModel(
                message: 'خطأ في السيرفر (Bad Response)',
                statusCode: response?.statusCode ?? 500,
              ),
      );
    default:
      throw ServerException(
        errorModel: ErrorModel(message: 'خطأ غير معروف', statusCode: 500),
      );
  }
}
