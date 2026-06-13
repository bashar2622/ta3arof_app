import 'package:ta3arof/data/models/achievement_badge_model.dart';

class InterestsModel {
  final List<InterestsModelData> data;

  InterestsModel({required this.data});
  factory InterestsModel.fromJson(Map<String, dynamic> json) {
    return InterestsModel(
      data: List<InterestsModelData>.from(
        json['interests'].map((item) => InterestsModelData.fromJson(item)),
      ),
    );
  }
}

class InterestsModelData {
  final int id;
  final String name;
  final BadgeModel badge; // إضافة حقل badge

  InterestsModelData({
    required this.id,
    required this.name,
    required this.badge,
  });

  factory InterestsModelData.fromJson(Map<String, dynamic> json) {
    return InterestsModelData(
      id: json['id'],
      name: json['name'],
      badge: BadgeModel.fromJson(json['badge']), // ربط الشارة بالاهتمام
    );
  }
}
