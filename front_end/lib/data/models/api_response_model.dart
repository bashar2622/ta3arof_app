// lib/data/models/api_response.dart
class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final dynamic errors;
  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory ApiResponse.fromJson(dynamic json, T Function(dynamic) fromJsonT) {
    if (json == null || json is! Map<String, dynamic>) {
      return ApiResponse(
        success: false,
        message: "استجابة غير صالحة",
        data: null,
        errors: "Invalid JSON",
      );
    }

    final bool status = json['success'] == true;
    final String message = json['message']?.toString() ?? "";
    final dynamic dataJson = json['data'];
    final dynamic errors = json['errors'];

    return ApiResponse<T>(
      success: status,
      message: message,
      data: dataJson == null ? null : fromJsonT(dataJson),
      errors: errors,
    );
  }
}
