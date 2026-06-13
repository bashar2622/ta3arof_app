abstract class InterfaceStorageService {
  String? get readAccessToken;
  String? get readRefreshToken;
  String? get readAccessExpiresAt;
  String? get readRefreshExpiresAt;
  int? get profileStep;
  String? get readPlan;

  Future<void> saveAccessToken({required String accessToken});
  Future<void> saveAccessExpiresAt({required String iso});
  Future<void> saveProfileStep({required int profileStep});
  Future<void> savePlan({required String plan});
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String accessExpiresAt, // ISO8601 string in UTC
    required String refreshExpiresAt,
  });
  Future<void> clear();
  Future<void> clearTokens();
}
