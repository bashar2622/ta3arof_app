import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';

class SpinResultModel {
  final int winningIndex;
  final PrizeModel prizeModel;

  SpinResultModel({required this.winningIndex, required this.prizeModel});

  factory SpinResultModel.fromJson(Map<String, dynamic> json) {
    return SpinResultModel(
      winningIndex: json['winning_index'],
      prizeModel: PrizeModel.fromJson(json['prize']),
    );
  }
}
