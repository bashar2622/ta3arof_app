// import 'package:ta3arof/core/constantse/api_end_points.dart';
// import 'package:ta3arof/core/utils/api/dio_consumer.dart';
// import 'package:ta3arof/data/models/api_response_model.dart';
// import 'package:ta3arof/data/models/user_all_details_model.dart';

// class UserSearchRepository {
//   final DioConsumer dio;
//   UserSearchRepository({required this.dio});
//   Future<ApiResponse<UserAllDetailsModel>> findUserByQuery(String query) async {
//     try {
//       final response = await dio.get(
//         EndPoint.searchForUserProfile,
//         queryParameters: {'identifier': query},
//       );

//       if (response.statusCode == 200 && response.data['user'] != null) {
//         return ApiResponse.fromJson(
//           response,
//           (json) => UserAllDetailsModel.fromJson(json),
//         );
//       } else {

//       }
//     } catch (e) {
//       rethrow; // نترك الـ Bloc يتعامل مع الخطأ
//     }
//   }
// }
