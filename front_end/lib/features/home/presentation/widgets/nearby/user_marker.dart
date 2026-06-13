// بناء الماركر الاحترافي للمستخدمين
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';

Widget buildUserMarker(
  String img,
  bool isPremium,
  bool isOnline,
  bool isVerified,
) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      // الصورة الشخصية مع إطار بريميوم أو عادي
      Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isPremium
              ? const LinearGradient(colors: [Colors.amber, Colors.orange])
              : null,
          color: isPremium ? null : Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: CachedNetworkImageProvider(EndPoint.images + img),
          // child: CachedNetworkImage(imageUrl: EndPoint.images + img),
        ),
      ),

      // نقطة الأونلاين (تصميم عصري)
      Positioned(
        right: 2,
        bottom: 2,
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: isOnline ? Colors.green : Colors.grey,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
      ),

      // شارة التوثيق
      if (isVerified)
        const Positioned(
          right: -2,
          top: -2,
          child: Icon(Icons.verified, color: Colors.blue, size: 18),
        ),
    ],
  ).animate().scale(duration: 300.ms, curve: Curves.bounceIn);
}
