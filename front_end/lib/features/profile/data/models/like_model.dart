class LikeScreenResponse {
  final int isPremium;
  final List<LikeScreenModel> data;

  LikeScreenResponse({required this.isPremium, required this.data});

  factory LikeScreenResponse.fromJson(Map<String, dynamic> json) {
    return LikeScreenResponse(
      isPremium: json['is_premium'] ?? false,
      data: List<LikeScreenModel>.from(
        json['data'].map((e) => LikeScreenModel.fromJson(e)),
      ),
    );
  }
}

class LikeScreenModel {
  final int id;
  final int userId;
  final String avatart;
  final bool isBlurred;
  final String name;
  final String likedAt;

  LikeScreenModel({
    required this.name,
    required this.id,
    required this.userId,
    required this.avatart,
    required this.isBlurred,
    required this.likedAt,
  });

  factory LikeScreenModel.fromJson(Map<String, dynamic> json) {
    return LikeScreenModel(
      name: json['name'],
      id: json['id'],
      userId: json['user_id'] ?? 0,
      avatart: json['avatar'],
      isBlurred: json['is_blurred'] ?? false,
      likedAt: json['liked_at'],
    );
  }
}

class WhoILikedResponse {
  final bool success;
  final List<WhoILikedModel> data;

  WhoILikedResponse({required this.success, required this.data});

  factory WhoILikedResponse.fromJson(Map<String, dynamic> json) {
    return WhoILikedResponse(
      success: json['success'] ?? false,
      data: List<WhoILikedModel>.from(
        json['data'].map((e) => WhoILikedModel.fromJson(e)),
      ),
    );
  }
}

class WhoILikedModel {
  final int id;
  final int userId;
  final String avatart;
  final String name;
  final String likedAt;

  WhoILikedModel({
    required this.name,
    required this.id,
    required this.userId,
    required this.avatart,
    required this.likedAt,
  });

  factory WhoILikedModel.fromJson(Map<String, dynamic> json) {
    return WhoILikedModel(
      name: json['name'],
      id: json['id'],
      userId: json['user_id'],
      avatart: json['avatar'],
      likedAt: json['liked_at'],
    );
  }
}
