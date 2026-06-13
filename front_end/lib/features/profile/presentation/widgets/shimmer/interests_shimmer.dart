import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/loading_shimmer.dart';

Widget buildInterestsShimmer(double screenWidth) {
  return LoadingShimmer(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 20, width: 100, color: Colors.white), // العنوان
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(
              4,
              (index) => Container(
                height: 35,
                width: 90,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
