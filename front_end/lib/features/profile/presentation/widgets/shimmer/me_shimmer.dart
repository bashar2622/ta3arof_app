import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/loading_shimmer.dart';

Widget buildMeShimmer(double screenWidth) {
  return LoadingShimmer(
    child: Column(
      children: [
        // مكان الصورة الكبيرة
        Container(height: 280, width: double.infinity, color: Colors.white),
        const SizedBox(height: 15),
        // مكان الاسم
        Container(
          height: 25,
          width: screenWidth * 0.4,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 10),
        // مكان الموقع (Damascus)
        Container(
          height: 15,
          width: screenWidth * 0.2,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ],
    ),
  );
}
