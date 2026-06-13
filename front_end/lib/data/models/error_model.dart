class ErrorModel {
  final int statusCode;
  final String message;

  ErrorModel({required this.statusCode, required this.message});

  factory ErrorModel.fromJson(dynamic json) {
    if (json == null) {
      return ErrorModel(
        statusCode: 400,
        message: "استجابة غير صالحة من الخادم",
      );
    }

    if (json is String) {
      return ErrorModel(statusCode: 400, message: json);
    }

    if (json is Map<String, dynamic>) {
      final statusCode = json['statusCode'] as int? ?? 400;
      final rawMessage = json['message'];
      if (rawMessage is String) {
        return ErrorModel(statusCode: statusCode, message: rawMessage);
      }
      if (rawMessage is Map) {
        try {
          final firstKey = rawMessage.keys.first;
          final value = rawMessage[firstKey];
          if (value is List && value.isNotEmpty) {
            return ErrorModel(
              statusCode: statusCode,
              message: value.first.toString(),
            );
          } else {
            return ErrorModel(
              statusCode: statusCode,
              message: value.toString(),
            );
          }
        } catch (_) {
          return ErrorModel(
            statusCode: statusCode,
            message: "هناك خطأ في تنسيق رسائل التحقق",
          );
        }
      }
      return ErrorModel(
        statusCode: statusCode,
        message: "خطأ غير معروف من الخادم",
      );
    }

    return ErrorModel(statusCode: 400, message: "خطأ غير متوقع");
  }
}
