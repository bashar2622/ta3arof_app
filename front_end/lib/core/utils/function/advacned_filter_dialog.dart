import 'package:flutter/material.dart';

void showAdvancedFilterDialog(BuildContext context) {
  RangeValues ageRange = const RangeValues(20, 35);
  bool onlyVerified = false;
  bool premiumDistance = false;
  bool premiumOnline = false;

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "",
    transitionDuration: const Duration(milliseconds: 300),

    pageBuilder: (_, __, ___) => const SizedBox.shrink(),

    transitionBuilder: (context, animation, _, child) {
      return Transform.scale(
        scale: Curves.easeOutBack.transform(animation.value),
        child: AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),

          content: StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TITLE
                      Text(
                        "تصفية متقدمة",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),

                      /// AGE FILTER
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Theme.of(context).cardColor,
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 6,
                              color: Colors.black12,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "العمر",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            RangeSlider(
                              values: ageRange,
                              min: 18,
                              max: 100,
                              divisions: 82,
                              labels: RangeLabels(
                                "${ageRange.start.toInt()}",
                                "${ageRange.end.toInt()}",
                              ),
                              onChanged: (v) => setState(() => ageRange = v),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// FREE FILTER
                      SwitchListTile(
                        title: Text("المستخدمون الموثقون ✔"),
                        value: onlyVerified,
                        onChanged: (v) => setState(() => onlyVerified = v),
                      ),

                      const SizedBox(height: 12),

                      /// PREMIUM SECTION
                      Text(
                        "🔐 فلاتر Premium",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),

                      const SizedBox(height: 8),

                      /// Premium Distance
                      Opacity(
                        opacity: 0.5,
                        child: SwitchListTile(
                          title: Row(
                            children: const [
                              Icon(Icons.lock, size: 16),
                              SizedBox(width: 6),
                              Text("تصفية حسب المسافة"),
                            ],
                          ),
                          value: premiumDistance,
                          onChanged: (_) {
                            //   _showPremiumMessage(context);
                          },
                        ),
                      ),

                      /// Premium Online Now
                      Opacity(
                        opacity: 0.5,
                        child: SwitchListTile(
                          title: Row(
                            children: const [
                              Icon(Icons.lock, size: 16),
                              SizedBox(width: 6),
                              Text("عرض المتصلين الآن"),
                            ],
                          ),
                          value: premiumOnline,
                          onChanged: (_) {
                            // showPremiumMessage(context);
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// APPLY BUTTON
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, {
                            "ageRange": ageRange,
                            "verifiedOnly": onlyVerified,
                          });
                        },
                        child: const Text("تطبيق الفلاتر"),
                      ),

                      const SizedBox(height: 10),

                      /// UPGRADE BUTTON
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          //openPremiumScreen(context);
                        },
                        child: const Text("ترقية إلى Premium ⭐"),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  );
}
