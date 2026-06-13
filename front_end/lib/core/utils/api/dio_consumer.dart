import 'package:dio/dio.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio});

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    List<String>? filePaths,
    String? filename,
  }) async {
    try {
      final body = await _prepareBody(data, filePaths, filename, path);
      final response = await dio.post(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    List<String>? filePaths,
    String? filename,
  }) async {
    try {
      final body = await _prepareBody(data, filePaths, filename, path);
      final response = await dio.patch(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  Future<dynamic> _prepareBody(
    dynamic data,
    List<String>? filePaths,
    String? filename,
    String path,
  ) async {
    if (data == null || (data is Map && data.isEmpty)) {
      throw DioException(
        requestOptions: RequestOptions(path: path),
        error: 'Data is empty',
      );
    }
    if (filePaths == null || filePaths.isEmpty) {
      return data;
    }

    final map = Map<String, dynamic>.from(data ?? {});
    filename ??= 'image';

    map[filename] = await Future.wait(
      filePaths.map((p) => MultipartFile.fromFile(p)),
    );

    return FormData.fromMap(map);
  }
}
