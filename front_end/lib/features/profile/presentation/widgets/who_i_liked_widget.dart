import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/features/profile/data/models/like_model.dart';

class WhoILikedScreen extends StatelessWidget {
  const WhoILikedScreen({super.key});

  // محاكاة لجلب البيانات من السيرفر
  Future<List<WhoILikedModel>> fetchLikedUsers() async {
    final response = await sl<ApiConsumer>().get(EndPoint.whoILiked);
    Logger().i(response);
    final result = WhoILikedResponse.fromJson(response);
    Logger().i(result);
    return result.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("من أعجبت بهم")),
      body: FutureBuilder<List<WhoILikedModel>>(
        future: fetchLikedUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("لم تعجب بأحد بعد. ابدأ الاستكشاف!"),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: snapshot.data!.length,
            separatorBuilder: (context, index) => const Divider(height: 20),
            itemBuilder: (context, index) {
              final user = snapshot.data![index];
              return ListTile(
                leading: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      fit: BoxFit.cover,

                      imageUrl: EndPoint.images + user.avatart,
                    ),
                  ),
                ),
                title: Text(
                  user.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(user.likedAt),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () {
                    // منطق إلغاء الإعجاب
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
