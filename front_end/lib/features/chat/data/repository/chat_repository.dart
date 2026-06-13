// import 'package:dio/dio.dart';
// import 'package:logger/logger.dart';
// import 'package:ta3arof/core/constantse/api_end_points.dart';
// import 'package:ta3arof/core/utils/api/api_consumer.dart';
// import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';

// class ChatRepository {
//   final ApiConsumer _dio;
//   final int _currentUserId; // نحتاجه لتحديد isMe

//   ChatRepository(this._dio, this._currentUserId);

//   /// جلب الرسائل بين المستخدم الحالي ومستخدم آخر
//   Future<ChatResponseModel> fetchMessages(
//     int receiverId, {
//     int page = 1,
//   }) async {
//     try {
//       final response = await _dio.get(
//         '${EndPoint.getChatMessages}$receiverId',
//         queryParameters: {'page': page},
//       );
//       Logger().i(response);
//       // تحويل الـ JSON إلى Model
//       final chatResponse = ChatResponseModel.fromJson(response.data);

//       // إذا كانت هناك رسائل، نقوم بمعالجتها لتحديد isMe
//       if (chatResponse.paginationData != null) {
//         final processedMessages = chatResponse.paginationData!.messages.map((
//           msg,
//         ) {
//           return msg.copyWith(isMe: msg.senderId == _currentUserId);
//         }).toList();

//         // نحدث قائمة الرسائل داخل الكائن قبل إرجاعه
//         return ChatResponseModel(
//           status: chatResponse.status,
//           canChat: chatResponse.canChat,
//           connectionId: chatResponse.connectionId,
//           paginationData: ChatPaginationData(
//             currentPage: chatResponse.paginationData!.currentPage,
//             messages: processedMessages,
//             lastPage: chatResponse.paginationData!.lastPage,
//             total: chatResponse.paginationData!.total,
//             nextPageUrl: chatResponse.paginationData!.nextPageUrl,
//           ),
//         );
//       }

//       return chatResponse;
//     } on DioException catch (e) {
//       Logger().i(e);
//       throw _handleError(e);
//     }
//   }

//   /// إرسال رسالة جديدة
//   Future<MessagesModel> sendMessage(int receiverId, String text) async {
//     try {
//       final response = await _dio.post(
//         EndPoint.sendMessage,
//         data: {'receiver_id': receiverId, 'message': text},
//       );

//       final message = MessagesModel.fromJson(response.data['data']);

//       // نرجع الرسالة مع تحديد أنها لي (isMe = true)
//       return message.copyWith(isMe: true);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }

//   /// معالجة الأخطاء القادمة من السيرفر
//   String _handleError(DioException e) {
//     if (e.response != null && e.response?.data['message'] != null) {
//       return e.response!.data['message'];
//     }
//     return "حدث خطأ غير متوقع، حاول لاحقاً";
//   }
// }
