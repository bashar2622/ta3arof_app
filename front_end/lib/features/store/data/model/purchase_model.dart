import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';

class PurchaseModel {
  final String meesage;
  final bool success;

  PurchaseModel({required this.success, required this.meesage});
  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    return PurchaseModel(meesage: json['message'], success: json['success']);
  }
}

class PurchasePrizeModel {
  final String meesage;
  final bool success;
  final PrizeModel prize;

  PurchasePrizeModel({
    required this.success,
    required this.meesage,
    required this.prize,
  });
  factory PurchasePrizeModel.fromJson(Map<String, dynamic> json) {
    return PurchasePrizeModel(
      meesage: json['message'],
      success: json['success'],
      prize: PrizeModel.fromJson(json['prize']),
    );
  }
}
