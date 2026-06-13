import 'dart:convert';

import 'package:equatable/equatable.dart';

// الكلاس الرئيسي الموحد - يفضل استخدامه في كل مكان
class StreakModel extends Equatable {
  final int currentDay;
  final int totalDays;
  final String? lastCheckIn;
  final bool isCompleted;
  final bool canCheckIn;
  final String? dailyMessage;
  final List<StreakRewardModel> rewards;

  const StreakModel({
    required this.currentDay,
    required this.totalDays,
    this.lastCheckIn,
    required this.isCompleted,
    required this.canCheckIn,
    this.dailyMessage,
    required this.rewards,
  });

  factory StreakModel.fromJson(Map<String, dynamic> json) {
    var rewardsList = json['rewards'] != null
        ? List<StreakRewardModel>.from(
            json['rewards'].map((x) => StreakRewardModel.fromJson(x)),
          )
        : <StreakRewardModel>[];

    // ترتيب الجوائز تصاعدياً (من اليوم الأصغر إلى الأكبر)
    rewardsList.sort((a, b) => a.dayNumber.compareTo(b.dayNumber));
    return StreakModel(
      currentDay: (json['current_day'] as num? ?? 0).toInt(),
      totalDays: (json['total_days'] as num? ?? 0).toInt(),
      lastCheckIn: json['last_check_in']?.toString(),
      // حماية قصوى لقيم الـ bool
      isCompleted: json['is_completed'] == true || json['is_completed'] == 1,
      canCheckIn: json['can_check_in'] == true || json['can_check_in'] == 1,
      dailyMessage: json['daily_message'] ?? '',
      rewards: rewardsList,
    );
  }

  @override
  List<Object?> get props => [
    currentDay,
    totalDays,
    lastCheckIn,
    isCompleted,
    canCheckIn,
    dailyMessage,
    rewards,
  ];
}

class StreakRewardModel extends Equatable {
  final int id;
  final int value; // جعلناها آمنة ضد الـ null في الـ factory
  final String rewardType;
  final int dayNumber;
  final Map<String, dynamic>?
  meta; // أضفنا الـ meta للاستفادة من بيانات الجوائز

  const StreakRewardModel({
    required this.id,
    required this.dayNumber,
    required this.value,
    required this.rewardType,
    this.meta,
  });

  factory StreakRewardModel.fromJson(Map<String, dynamic> json) {
    return StreakRewardModel(
      id: (json['id'] as num? ?? 0).toInt(),
      dayNumber: (json['day_number'] as num? ?? 1).toInt(),
      // حل مشكلة الـ null في القيمة القادمة من الـ API
      value: json['value'] != null ? (json['value'] as num).toInt() : 0,
      rewardType: json['reward_type']?.toString() ?? '',
      // معالجة الـ meta إذا كانت نصاً محولاً لـ JSON (كما يظهر في ردك)
      meta: json['meta'] is String ? jsonDecode(json['meta']) : json['meta'],
    );
  }

  @override
  List<Object?> get props => [id, value, rewardType, dayNumber, meta];
}

class StreakResponse {
  final StreakModel streakModel; // تأكد أنها StreakModel وليس CheckInModel
  final bool success;

  StreakResponse({required this.streakModel, required this.success});

  factory StreakResponse.fromJson(Map<String, dynamic> json) {
    return StreakResponse(
      // السيرفر يرسل "success" وليس "status" حسب ردك السابق
      success: json['success'] ?? false,
      streakModel: StreakModel.fromJson(json['data'] ?? {}),
    );
  }
}
