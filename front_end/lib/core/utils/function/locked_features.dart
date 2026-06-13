import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/shared/widgets/animation.dart';
import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';

void showLockedFeatureDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => SlideFromLeft(
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: AppConstantce.padding * 3,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Container(
          constraints: BoxConstraints(maxWidth: 300),
          padding: EdgeInsets.all(AppConstantce.padding),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0E2947), Color(0xFF0B3C69)],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info, color: Colors.amber, size: 42),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Feature Unavailable",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "This feature is available in a later version.Stay tuned 😉",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 14),

                    CustomButton(
                      label: "Got it",
                      onPressed: () => context.pop(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
