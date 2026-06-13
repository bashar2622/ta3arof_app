import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';

abstract class OffersRemoteDataSource {
  Future<OfferResponse> getOffers();
  Future<dynamic> claimOffers(int id);
}

class OffersRemoteDataSourceImpl implements OffersRemoteDataSource {
  final ApiConsumer api;
  OffersRemoteDataSourceImpl(this.api);

  @override
  Future<OfferResponse> getOffers() async {
    Logger().i("Final URL: ${EndPoint.checkInStreak}");
    final response = await api.get(EndPoint.getOffers);
    Logger().i(response);

    return OfferResponse.fromJson(response);
  }

  @override
  Future claimOffers(int id) async {
    Logger().i("Final URL: ${EndPoint.checkInStreak}");
    final response = await api.get('${EndPoint.claimOffer}$id');
    return response;
  }
}
