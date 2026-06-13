// lib/core/utils/storage/refresh_token_repo.dart

import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/error/exceptions.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/storage/interface_storage_service.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/data/models/error_model.dart';
import 'package:ta3arof/data/models/user_model.dart';

class RefreshTokenRepo {
  final ApiConsumer api;
  final InterfaceStorageService tokenStorage;

  RefreshTokenRepo({required this.api, required this.tokenStorage});

  /// Attempts refresh. returns TokenPairModel on success, or null on fail.
  Future<UserModel?> refresh() async {
    final refreshToken = tokenStorage.readRefreshToken;

    try {
      final response = await api.post(
        EndPoint.refeshToken,
        data: {"refresh_token": refreshToken},
      );

      final parsed = ApiResponse.fromJson(
        response,
        (json) => UserModel.fromJson(json),
      );

      final tokens = parsed.data!.tokenPair;
      await tokenStorage.saveTokens(
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken,
        accessExpiresAt:
            tokens.accessTokenExpiresAt?.toIso8601String() ??
            DateTime.now().toUtc().toIso8601String(),
        refreshExpiresAt:
            tokens.refreshTokenExpiresAt?.toIso8601String() ??
            DateTime.now().toUtc().toIso8601String(),
      );

      return parsed.data;
    } catch (e) {
      throw ServerException(
        errorModel: ErrorModel(statusCode: 400, message: e.toString()),
      );
    }
  }
}
