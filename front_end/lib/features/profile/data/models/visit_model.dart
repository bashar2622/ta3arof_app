class VisitedScreenResponse {
  final int isPremium;
  final List<VisitModel> data;

  VisitedScreenResponse({required this.isPremium, required this.data});

  factory VisitedScreenResponse.fromJson(Map<String, dynamic> json) {
    return VisitedScreenResponse(
      isPremium: json['is_premium'] ?? 0,
      data: List<VisitModel>.from(
        json['data'].map((e) => VisitModel.fromJson(e)),
      ),
    );
  }
}

class VisitModel {
  final int id;
  final int? userId; // يكون null لغير المشتركين في "من زارني"
  final String name;
  final String image;
  final String time;
  final bool isBlurred;

  VisitModel({
    required this.id,
    this.userId,
    required this.name,
    required this.image,
    required this.time,
    this.isBlurred = false,
  });

  factory VisitModel.fromJson(Map<String, dynamic> json) {
    return VisitModel(
      id: json['id'],
      userId: json['user_id'] ?? 0,
      name: json['name'] ?? 'زائر مجهول',
      image: json['image'] ?? 'default_avatar.png',
      time: json['time'] ?? '',
      isBlurred: json['is_blurred'] ?? false,
    );
  }
}
