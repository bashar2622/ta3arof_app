import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';

class InterestsStepShimmer extends StatelessWidget {
  final ThemeData theme;
  const InterestsStepShimmer({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return RepaintBoundary(
      child: Column(
        children: [
          /// BODY (CHIPS)
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(50, (index) => _shimmerChip(index)),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// BUTTON
          _shimmerBox(
            height: 48,
            width: double.infinity,
            radius: 16,
            context: context,
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// ───────────────────── SHIMMER HELPERS ─────────────────────

  Widget _shimmerBox({
    required double height,
    required double width,
    double radius = 12,
    required BuildContext context,
  }) {
    final appScale = AppScale(MediaQuery.of(context).size.width);

    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        constraints: BoxConstraints(
          maxWidth: Functions.buttonWidthConstraint(
            MediaQuery.of(context).size.width,
          ),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(
            appScale.radius(AppConstantce.borderRadius),
          ),
        ),
      ),
    );
  }

  Widget _shimmerChip(int index) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: 36,

        width: index % 2 == 0
            ? 100
            : index % 3 == 0
            ? 120
            : 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
