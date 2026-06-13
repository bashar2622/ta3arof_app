import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';

class StoreResponse {
  final Wallet? wallet;
  final List<CoinPlan> coinsPlans;
  final List<PointPlan> pointPlans;
  final List<PrizeModel> prizes;
  StoreResponse({
    this.wallet,
    required this.prizes,
    required this.coinsPlans,
    required this.pointPlans,
  });

  factory StoreResponse.fromJson(Map<String, dynamic> json) {
    // Wallet? userWallet;
    // if (json['wallet'] != null && (json['wallet'] as Map).isNotEmpty) {
    //   var walletMap = json['wallet'] as Map<String, dynamic>;
    //   var firstKey = walletMap.keys.first;
    //   userWallet = Wallet.fromJson(walletMap[firstKey]);
    // }

    return StoreResponse(
      prizes: List<PrizeModel>.from(
        json['prizes'].map((e) => PrizeModel.fromJson(e)) ?? [],
      ),
      wallet: Wallet.fromJson(json['wallet']),
      coinsPlans: List<CoinPlan>.from(
        json['coinsPlans']?.map((x) => CoinPlan.fromJson(x)) ?? [],
      ),
      pointPlans: List<PointPlan>.from(
        json['pointPlans']?.map((x) => PointPlan.fromJson(x)) ?? [],
      ),
    );
  }
}

class Wallet {
  final int id;
  final int userId;
  final int coins;
  final int points;
  final bool isWalletFrozen; // الحقل الجديد لتجميد المحفظة

  Wallet({
    required this.id,
    required this.userId,
    required this.coins,
    required this.points,
    required this.isWalletFrozen,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
    id: json["id"],
    userId: json["user_id"],
    coins: json["coins"] ?? 0,
    points: json["points"] ?? 0,
    // تحويل القيمة من Laravel (0 أو 1) إلى Boolean
    isWalletFrozen:
        json["is_wallet_frozen"] == 1 || json["is_wallet_frozen"] == true,
  );
}

class CoinPlan {
  final int id;
  final String name;
  final int coinsAmount;
  final double price;
  final String currency;
  final int bonusCoins; // حقل البونص الجديد
  final DateTime? bonusEndsAt; // تاريخ انتهاء البونص

  CoinPlan({
    required this.id,
    required this.name,
    required this.coinsAmount,
    required this.price,
    required this.currency,
    required this.bonusCoins,
    this.bonusEndsAt,
  });

  factory CoinPlan.fromJson(Map<String, dynamic> json) => CoinPlan(
    id: json["id"],
    name: json["name"],
    coinsAmount: json["coins_amount"],
    price: double.parse(json["price"].toString()),
    currency: json["currency"] ?? "USD",
    bonusCoins: json["bonus_coins"] ?? 0,
    bonusEndsAt: json["bonus_ends_at"] != null
        ? DateTime.tryParse(json["bonus_ends_at"])
        : null,
  );

  // دالة مساعدة للتحقق إذا كان البونص متاحاً حالياً
  bool get isBonusValid =>
      bonusCoins > 0 &&
      (bonusEndsAt == null || bonusEndsAt!.isAfter(DateTime.now()));
}

class PointPlan {
  final int id;
  final String name;
  final int pointsAmount;
  final int coinsCost;
  final int bonusPoints; // حقل البونص الجديد
  final DateTime? bonusEndsAt; // تاريخ انتهاء البونص

  PointPlan({
    required this.id,
    required this.name,
    required this.pointsAmount,
    required this.coinsCost,
    required this.bonusPoints,
    this.bonusEndsAt,
  });

  factory PointPlan.fromJson(Map<String, dynamic> json) => PointPlan(
    id: json["id"],
    name: json["name"],
    pointsAmount: json["points_amount"],
    coinsCost: json["coins_cost"],
    bonusPoints: json["bonus_points"] ?? 0,
    bonusEndsAt: json["bonus_ends_at"] != null
        ? DateTime.tryParse(json["bonus_ends_at"])
        : null,
  );

  // دالة مساعدة للتحقق إذا كان البونص متاحاً حالياً
  bool get isBonusValid =>
      bonusPoints > 0 &&
      (bonusEndsAt == null || bonusEndsAt!.isAfter(DateTime.now()));
}
