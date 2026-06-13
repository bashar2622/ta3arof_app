import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';

class MyInterests extends StatelessWidget {
  const MyInterests({
    super.key,
    required this.screenWidth,
    required this.theme,
    required this.interests, // نمرر الاهتمامات من الـ Bloc
  });

  final double screenWidth;
  final ThemeData theme;
  final List<InterestModel>
  interests; // مصفوفة الاهتمامات القادمة من الباك إيند

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "الاهتمامات",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              // عند الكبس على تعديل، ممكن تفتح شاشة اختيار الاهتمامات
              IconButton(
                onPressed: () {
                  context.push(
                    AppScreensKeys.updateIntersts,
                    extra: {
                      'bloc': context.read<ProfileBloc>(),
                      'data': interests,
                    },
                  );
                },
                icon: const Icon(Icons.edit_note, size: 28),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(12),
          width: screenWidth,
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary.withOpacity(0.03),
            borderRadius: BorderRadius.circular(20),
          ),
          child: interests.isEmpty
              ? const Center(child: Text("لم تقم بإضافة اهتمامات بعد"))
              : Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: interests
                      .map((item) => _interestChip(item.name))
                      .toList(),
                ),
        ),
      ],
    );
  }

  // ويدجت صغير لعرض كل اهتمام
  Widget _interestChip(String label) {
    // مصفوفة ألوان عشوائية أو ثابتة لتعطي شكل جميل
    final Color randomColor =
        (Colors.primaries[label.length % Colors.primaries.length]);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: randomColor.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.tag, size: 14, color: randomColor), // أيقونة موحدة أو ذكية
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: randomColor,
            ),
          ),
        ],
      ),
    );
  }
}
