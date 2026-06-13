import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';

abstract class StoreRemoteDataSource {
  Future<ApiResponse<StoreResponse>> getuserStore();
  Future<PurchaseModel> purchase(StoreEntity data);
  Future<PurchaseModel> exchangePoints(int id);
  Future<PurchasePrizeModel> exchangePrizes(int id);
}

class StoreRemoteDataSourceImpl extends StoreRemoteDataSource {
  final ApiConsumer apiConsumer;
  StoreRemoteDataSourceImpl(this.apiConsumer);
  @override
  Future<ApiResponse<StoreResponse>> getuserStore() async {
    final response = await apiConsumer.get(EndPoint.getUserStore);
    Logger().i(response);

    return ApiResponse.fromJson(
      response,
      (json) => StoreResponse.fromJson(json),
    );
  }

  @override
  Future<PurchaseModel> purchase(StoreEntity data) async {
    final response = await apiConsumer.post(
      EndPoint.purcheCoins,
      data: {'plan_id': data.planId, 'method': data.method},
      filename: 'receipt_image',
      filePaths: [data.reciptImage],
    );

    return PurchaseModel.fromJson(response);
  }

  @override
  Future<PurchaseModel> exchangePoints(int id) async {
    final response = await apiConsumer.patch(
      '${EndPoint.exchangePoints}$id',
      data: {'plan_id': id},
    );
    Logger().i(response);
    return PurchaseModel.fromJson(response);
  }

  @override
  Future<PurchasePrizeModel> exchangePrizes(int id) async {
    final response = await apiConsumer.patch(
      '${EndPoint.prizeExchange}$id',
      data: {'plan_id': id},
    );
    Logger().i(response);
    return PurchasePrizeModel.fromJson(response);
  }
}
