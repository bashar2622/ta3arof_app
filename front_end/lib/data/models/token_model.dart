// lib/models/token_model.dart
class TokenPairModel {
  final String tokenType;
  final String accessToken;
  final DateTime? accessTokenExpiresAt;
  final String refreshToken;
  final DateTime? refreshTokenExpiresAt;

  TokenPairModel({
    required this.tokenType,
    required this.accessToken,
    required this.accessTokenExpiresAt,
    required this.refreshToken,
    required this.refreshTokenExpiresAt,
  });

  factory TokenPairModel.fromJson(Map<String, dynamic> json) {
    return TokenPairModel(
      tokenType: json['token_type'] as String,
      accessToken: json['access_token'] as String,
      accessTokenExpiresAt: json['access_token_expires_at'] != null
          ? DateTime.parse(json['access_token_expires_at'])
          : null,
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpiresAt: json['refresh_token_expires_at'] != null
          ? DateTime.parse(json['refresh_token_expires_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token_type': tokenType,
      'access_token': accessToken,
      'access_token_expires_at': accessTokenExpiresAt?.toIso8601String(),
      'refresh_token': refreshToken,
      'refresh_token_expires_at': refreshTokenExpiresAt?.toIso8601String(),
    };
  }
}
