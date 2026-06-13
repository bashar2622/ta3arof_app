import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/features/profile/data/models/like_model.dart';

class WhoLikedMeScreen extends StatelessWidget {
  final bool isUserPremium; // تمرير حالة المستخدم الحالية

  const WhoLikedMeScreen({super.key, required this.isUserPremium});

  Future<List<LikeScreenModel>> fetchWhoLikedMe() async {
    final response = await sl<ApiConsumer>().get(EndPoint.whoLikedMe);
    Logger().i(response);
    final result = LikeScreenResponse.fromJson(response);
    Logger().i(result);
    return result.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("من أعجبوا بي")),
      body: FutureBuilder<List<LikeScreenModel>>(
        future: fetchWhoLikedMe(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final user = snapshot.data![index];

              return Card(
                elevation: 0,
                color: Colors.grey.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Stack(
                      children: [
                        Container(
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
                        // تطبيق التمويه إذا لم يكن المستخدم بريميوم
                        if (!isUserPremium)
                          Positioned.fill(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                              child: Container(
                                color: Colors.black.withValues(alpha: 0.1),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  title: Text(
                    isUserPremium ? user.name : "مستخدم معجب بك",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isUserPremium ? Colors.black : Colors.grey,
                    ),
                  ),
                  subtitle: Text(user.likedAt),
                  trailing: isUserPremium
                      ? const Icon(Icons.arrow_forward_ios, size: 16)
                      : Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "كشف الهوية",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                  onTap: () {
                    if (isUserPremium) {
                      // انتقال لبروفايل الشخص
                    } else {
                      // إظهار صفحة الاشتراك Premium
                    }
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
