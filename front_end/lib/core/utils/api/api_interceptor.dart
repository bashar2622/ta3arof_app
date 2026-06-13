import 'dart:async';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/utils/logout_reason.dart';
import 'package:ta3arof/core/utils/storage/interface_storage_service.dart';
import 'package:ta3arof/core/utils/storage/refresh_token_repo.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';

class ApiInterceptor extends Interceptor {
  final InterfaceStorageService storage;
  final RefreshTokenRepo refreshRepo;
  final AuthBloc authBloc;
  final Dio dio;
  final Dio cleanDio; // التغيير هنا

  bool _isRefreshing = false;
  final List<_QueuedRequest> _queue = [];

  ApiInterceptor({
    required this.cleanDio,
    required this.storage,
    required this.refreshRepo,
    required this.authBloc,
    required this.dio,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // 1. استثناء مسارات المصادقة (لا تحتاج توكن)
    final isAuthRequest =
        options.path.contains('/api/login') ||
        options.path.contains('/api/register') ||
        options.path.contains('/api/refresh');

    if (isAuthRequest) return handler.next(options);

    // 2. إضافة التوكن للطلبات الأخرى
    final token = storage.readAccessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final status = err.response?.statusCode;
    final originalRequest = err.requestOptions;

    // --- حالة 403: ممنوع (Forbidden) ---
    if (status == 403) {
      Logger().w('403 Forbidden: User is blocked');
      authBloc.add(const AuthEvent.logOut(reason: AuthLogoutReason.blocked));
      return handler.next(err);
    }

    // --- حالة 423: مقفل (Pinned/Locked) ---
    if (status == 423) {
      Logger().w('423 Locked: Device or account pinned');
      authBloc.add(const AuthEvent.logOut(reason: AuthLogoutReason.pinned));
      return handler.next(err);
    }

    // --- حالة 401: غير مصرح (Unauthorized / Token Expired) ---
    if (status == 401) {
      // أ. إذا فشل طلب الـ Refresh نفسه بـ 401، يعني الـ Refresh Token ميت
      if (originalRequest.path.contains('/api/refresh')) {
        Logger().e('Refresh token itself expired. Logging out...');
        authBloc.add(
          const AuthEvent.logOut(reason: AuthLogoutReason.refreshTokenFailed),
        );
        return handler.next(err);
      }

      // ب. إذا كان هناك عملية تحديث جارية حالياً، انتظر في الطابور
      if (_isRefreshing) {
        final completer = Completer<Response>();
        _queue.add(_QueuedRequest(originalRequest, completer));
        try {
          final res = await completer.future;
          return handler.resolve(res);
        } catch (e) {
          return handler.next(err);
        }
      }

      // ج. بدء عملية الـ Silent Refresh
      _isRefreshing = true;
      try {
        Logger().i('Access Token expired. Attempting Silent Refresh...');
        final result = await refreshRepo.refresh();
        final newTokens = result?.tokenPair;

        if (newTokens != null) {
          // تحديث الـ AuthBloc بالبيانات الجديدة
          authBloc.add(
            AuthEvent.setAuthenticated(
              plan: result!.userModel.plan ?? 'free',
              profileStep: result.userModel.profileModel.profileStep,
              accessToken: newTokens.accessToken,
              refreshToken: newTokens.refreshToken,
              accessExpIso:
                  newTokens.accessTokenExpiresAt?.toIso8601String() ?? "",
              refreshExpIso:
                  newTokens.refreshTokenExpiresAt?.toIso8601String() ??
                  storage.readRefreshExpiresAt ??
                  "",
            ),
          );

          // إعادة تنفيذ الطلب الأصلي بالتوكن الجديد
          final response = await _retry(originalRequest, newTokens.accessToken);

          // إكمال باقي الطلبات التي كانت في الطابور
          _completeQueueWithResponse(newTokens.accessToken);

          return handler.resolve(response);
        } else {
          throw Exception("Refresh response returned null tokens");
        }
      } on ServerException catch (e) {
        Logger().e('Silent Refresh failed: ${e.errorModel.message}');
        _completeQueueWithError(e);
        // هنا نقرر سبب الخروج: غالباً انتهاء جلسة
        authBloc.add(
          const AuthEvent.logOut(reason: AuthLogoutReason.sessionExpired),
        );
        return handler.next(err);
      } finally {
        _isRefreshing = false;
      }
    }

    // أي خطأ آخر مرره بشكل طبيعي
    return handler.next(err);
  }

  // دالة إعادة تنفيذ الطلب
  Future<Response> _retry(RequestOptions requestOptions, String token) {
    final options = Options(
      method: requestOptions.method,
      headers: {...requestOptions.headers, 'Authorization': 'Bearer $token'},
    );

    return cleanDio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  void _completeQueueWithResponse(String newToken) async {
    for (var item in _queue) {
      try {
        final res = await _retry(item.request, newToken);
        item.completer.complete(res);
      } catch (e) {
        item.completer.completeError(e);
      }
    }
    _queue.clear();
  }

  void _completeQueueWithError(Object err) {
    for (var item in _queue) {
      if (!item.completer.isCompleted) item.completer.completeError(err);
    }
    _queue.clear();
  }
}

class _QueuedRequest {
  final RequestOptions request;
  final Completer<Response> completer;
  _QueuedRequest(this.request, this.completer);
}
