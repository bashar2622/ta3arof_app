import 'package:flutter/material.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';
import 'package:ta3arof/data/models/interests_model.dart';

class InterestsSelectorView extends StatelessWidget {
  final List<InterestsModelData> allInterests;
  final List<int> selectedIds;
  final ValueChanged<int> onToggle;
  final AppScale scale;
  final ThemeData theme;

  const InterestsSelectorView({
    super.key,
    required this.allInterests,
    required this.selectedIds,
    required this.onToggle,
    required this.scale,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    if (allInterests.isEmpty) {
      return const Center(child: Text('لا توجد اهتمامات حالياً'));
    }

    // 1. منطق التصنيف (Grouping) صار جوات الـ build
    final interestsByCategory = {
      'interests_badges': <InterestsModelData>[],
      'relationship_badges': <InterestsModelData>[],
      'education_career_badges': <InterestsModelData>[],
      'lifestyle_badges': <InterestsModelData>[],
    };

    for (var interest in allInterests) {
      final category = interest.badge.name;
      if (interestsByCategory.containsKey(category)) {
        interestsByCategory[category]?.add(interest);
      }
    }

    // 2. بناء الـ Grid
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInterestSection(
              'ما هو هدفك من هذا التطبيق',
              interestsByCategory['relationship_badges'] ?? [],
            ),
            SizedBox(height: scale.space(20)),
            _buildInterestSection(
              'أخبرنا قليلاً عن شغفك',
              interestsByCategory['interests_badges'] ?? [],
            ),
            SizedBox(height: scale.space(20)),
            _buildInterestSection(
              'نمط حياتك؟',
              interestsByCategory['lifestyle_badges'] ?? [],
            ),
            SizedBox(height: scale.space(20)),
            _buildInterestSection(
              'ما هو تحصيلك العلمي',
              interestsByCategory['education_career_badges'] ?? [],
            ),
          ],
        ),
      ),
    );
  }

  // 3. دالة بناء القسم (Section)
  Widget _buildInterestSection(
    String title,
    List<InterestsModelData> interests,
  ) {
    if (interests.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        SizedBox(height: scale.space(8)),
        Wrap(
          spacing: scale.space(10),
          runSpacing: scale.space(10),
          children: interests.map((interest) {
            // فحص هل العنصر مختار أم لا بناءً على القائمة الممرة من الأب
            final isSelected = selectedIds.contains(interest.id);

            return GestureDetector(
              onTap: () => onToggle(interest.id), // نرسل الـ ID للأب وهو يتصرف
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: scale.space(18),
                  vertical: scale.space(10),
                ),
                decoration: BoxDecoration(
                  color: isSelected ? theme.primaryColor : Colors.white,
                  borderRadius: BorderRadius.circular(scale.radius(25)),
                  border: Border.all(
                    color: isSelected
                        ? theme.primaryColor
                        : Colors.grey.shade300,

                    width: 1.2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: theme.primaryColor.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  interest.name,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
