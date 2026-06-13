import 'package:flutter/material.dart';

void showPremiumFeatures(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      final theme = Theme.of(context);

      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ICON
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.amber.withValues(alpha: 0.15),
                ),
                child: const Icon(
                  Icons.workspace_premium,
                  color: Colors.amber,
                  size: 48,
                ),
              ),

              const SizedBox(height: 16),

              // TITLE
              Text(
                "اشترك في Premium",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // SUBTITLE
              Text(
                "افتح جميع المزايا وتميّز عن الآخرين",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),

              const SizedBox(height: 20),

              // FEATURES
              // featureItem("معرفة من أعجب بك"),
              // featureItem("فلاتر متقدمة"),
              // featureItem("الوصول حسب الموقع"),
              // featureItem("ظهور أعلى للمستخدمين"),
              const SizedBox(height: 24),

              // CTA BUTTON
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // open subscription flow
                  },
                  child: const Text("ترقية الآن"),
                ),
              ),

              const SizedBox(height: 8),

              // LATER
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("ربما لاحقًا"),
              ),
            ],
          ),
        ),
      );
    },
  );
}
