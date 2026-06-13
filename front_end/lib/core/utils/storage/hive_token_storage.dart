import 'package:hive/hive.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/utils/storage/interface_storage_service.dart';

class HiveStorageService extends InterfaceStorageService {
  final Box _box;
  HiveStorageService(this._box);

  @override
  Future<void> clear() async => await _box.clear();

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String accessExpiresAt, // ISO8601 string in UTC
    required String refreshExpiresAt, // ISO8601 string in UTC
  }) async {
    await _box.put(AppConstantce.accessToken, accessToken);
    await _box.put(AppConstantce.refreshToken, refreshToken);
    await _box.put(AppConstantce.accessExp, accessExpiresAt);
    await _box.put(AppConstantce.refreshExp, refreshExpiresAt);
  }

  @override
  String? get readAccessExpiresAt => _box.get(AppConstantce.accessExp);
  @override
  String? get readAccessToken => _box.get(AppConstantce.accessToken);
  @override
  String? get readRefreshExpiresAt => _box.get(AppConstantce.refreshExp);
  @override
  String? get readRefreshToken => _box.get(AppConstantce.refreshToken);

  @override
  Future<void> saveAccessExpiresAt({required String iso}) async =>
      await _box.put(AppConstantce.refreshExp, iso);

  @override
  Future<void> saveAccessToken({required String accessToken}) async =>
      await _box.put(AppConstantce.accessToken, accessToken);

  @override
  int? get profileStep => _box.get('profile_step');

  @override
  Future<void> saveProfileStep({required int profileStep}) async {
    await _box.put('profile_step', profileStep);
  }

  @override
  Future<void> clearTokens() async {
    await _box.delete(AppConstantce.accessExp);
    await _box.delete(AppConstantce.refreshExp);
    await _box.delete(AppConstantce.refreshToken);
    await _box.delete(AppConstantce.accessToken);
  }

  @override
  Future<void> savePlan({required String plan}) async {
    await _box.put('plan', plan);
  }

  @override
  String? get readPlan => _box.get('plan') ?? 'free';
}
