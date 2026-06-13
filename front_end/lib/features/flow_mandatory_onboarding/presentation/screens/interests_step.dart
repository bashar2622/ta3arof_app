import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/utils/function/error_snackbar.dart';

import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/shared/widgets/shared/interests/button.dart';
import 'package:ta3arof/shared/widgets/shared/interests/interests_selector_view.dart';
import 'package:ta3arof/shared/widgets/shared/interests/interests_shimmer.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class InterestsStep extends StatefulWidget {
  final VoidCallback onNext;
  const InterestsStep({super.key, required this.onNext});

  @override
  State<InterestsStep> createState() => _InterestsStepState();
}

class _InterestsStepState extends State<InterestsStep> {
  @override
  void initState() {
    super.initState();
    context.read<FlowmandatoryonboardingBloc>().add(const LoadInterestsEvent());
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final scale = context.appScale;

    return BlocConsumer<
      FlowmandatoryonboardingBloc,
      FlowmandatoryonboardingState
    >(
      listenWhen: (p, c) =>
          p.error != c.error ||
          p.isSubmittingInterests != c.isSubmittingInterests,
      listener: (context, state) {
        if (state.isSubmittingInterests) {
          LoadingDialog.show(context, title: 'جاري حفظ تقدمي ...');
        } else {
          LoadingDialog.hide(context);
        }

        if (state.error != null) {
          showErrorSnackBar(state.error!, context);
        }
        if (!state.isSubmittingInterests &&
            state.error == null &&
            state.currentStep == 3) {
          widget.onNext.call();
        }
      },
      builder: (context, state) {
        final bool canProceed = state.data.interests.length >= 2;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: scale.space(10)),
            Text(
              "ماذا تحب؟ ✨",
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onPrimary,
              ),
            ),
            SizedBox(height: scale.space(8)),
            Text(
              "اختر 5 اهتمامات على الأقل لنعرفك على أشخاص يشبهونك.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
            SizedBox(height: scale.space(25)),

            /// CONTENT
            Expanded(
              child:
                  state.isLoadingInterests == true &&
                      state.failureLoadIntersts == false
                  ? InterestsStepShimmer(theme: theme)
                  : state.isLoadingInterests == false &&
                        state.failureLoadIntersts == true
                  ? AppEmptyState(
                      title: "المكان هادئ هنا!",
                      message: "حدث مشكلة أثناء تحميل البيانات",
                      icon: Icons.people_outline_rounded,
                      buttonText: "تحديث",
                      onAction: () => context
                          .read<FlowmandatoryonboardingBloc>()
                          .add(const LoadInterestsEvent()),
                    )
                  : InterestsSelectorView(
                      allInterests: state.availableInterests, // جاية من البلوك
                      selectedIds: state.data.interests, // جاية من البلوك
                      scale: scale,
                      theme: theme,
                      onToggle: (id) {
                        // هون منعمل الـ Logic تبعنا:
                        final currentList = List<int>.from(
                          state.data.interests,
                        );
                        if (currentList.contains(id)) {
                          currentList.remove(id);
                        } else {
                          currentList.add(id);
                        }
                        // نرسل الحدث للبلوك
                        context.read<FlowmandatoryonboardingBloc>().add(
                          UpdateSelectedInterestsEvent(currentList),
                        );
                      },
                    ),
              // _buildInterestsGrid(state, scale, theme),
            ),
            SizedBox(height: scale.space(20)),
            buildSubmitButton(
              canProceed: canProceed,
              context: context,
              onSubmit: () {
                context.read<FlowmandatoryonboardingBloc>().add(
                  const SubmitStep3Event(),
                );
              },
            ),

            SizedBox(height: scale.space(10)),
          ],
        );
      },
    );
  }

  // Widget _buildInterestsGrid(
  //   FlowmandatoryonboardingState state,
  //   AppScale scale,
  //   ThemeData theme,
  // ) {
  //   if (state.availableInterests.isEmpty) {
  //     return const Center(child: Text('لا توجد اهتمامات حالياً'));
  //   }

  //   // تصنيف الاهتمامات حسب نوع badge
  //   final interestsByCategory = {
  //     'interests_badges': <InterestsModelData>[],
  //     'relationship_badges': <InterestsModelData>[],
  //     'education_career_badges': <InterestsModelData>[],
  //     'lifestyle_badges': <InterestsModelData>[],
  //   };

  //   // تصنيف الاهتمامات بناءً على badge
  //   for (var interest in state.availableInterests) {
  //     if (interest.badge.name == 'interests_badges') {
  //       interestsByCategory['interests_badges']?.add(interest);
  //     } else if (interest.badge.name == 'relationship_badges') {
  //       interestsByCategory['relationship_badges']?.add(interest);
  //     } else if (interest.badge.name == 'education_career_badges') {
  //       interestsByCategory['education_career_badges']?.add(interest);
  //     } else if (interest.badge.name == 'lifestyle_badges') {
  //       interestsByCategory['lifestyle_badges']?.add(interest);
  //     }
  //   }

  //   return SingleChildScrollView(
  //     physics: const BouncingScrollPhysics(),
  //     child: Container(
  //       padding: const EdgeInsets.all(16),
  //       decoration: BoxDecoration(
  //         color: Colors.white.withOpacity(0.9),
  //         borderRadius: BorderRadius.circular(30),
  //         boxShadow: [
  //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
  //         ],
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           _buildInterestSection(
  //             'ما هو هدفك من هذا التطبيق',
  //             interestsByCategory['relationship_badges'] ?? [],
  //             state,
  //             scale,
  //             theme,
  //           ),
  //           SizedBox(height: scale.space(20)),
  //           _buildInterestSection(
  //             'أخبرنا قليلا عن شغفك',
  //             interestsByCategory['interests_badges'] ?? [],
  //             state,
  //             scale,
  //             theme,
  //           ),
  //           SizedBox(height: scale.space(20)),
  //           _buildInterestSection(
  //             'نمط حياتك؟',
  //             interestsByCategory['lifestyle_badges'] ?? [],
  //             state,
  //             scale,
  //             theme,
  //           ),
  //           SizedBox(height: scale.space(20)),

  //           // قسم اهتمامات `relationship_badges`
  //           _buildInterestSection(
  //             'ما هى تحصيلك العلمي',
  //             interestsByCategory['education_career_badges'] ?? [],
  //             state,
  //             scale,
  //             theme,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // // دالة مساعدة لبناء كل قسم من الاهتمامات
  // Widget _buildInterestSection(
  //   String sectionTitle,
  //   List<InterestsModelData> interests,
  //   FlowmandatoryonboardingState state,
  //   AppScale scale,
  //   ThemeData theme,
  // ) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         sectionTitle,
  //         style: theme.textTheme.titleLarge?.copyWith(
  //           fontWeight: FontWeight.bold,
  //           color: theme.colorScheme.primary,
  //         ),
  //       ),
  //       SizedBox(height: scale.space(8)),
  //       Wrap(
  //         spacing: scale.space(10),
  //         runSpacing: scale.space(10),
  //         children: interests.map((interest) {
  //           final isSelected = state.data.interests.contains(interest.id);

  //           return GestureDetector(
  //             onTap: () => _onToggleInterest(state, interest.id),
  //             child: AnimatedContainer(
  //               duration: const Duration(milliseconds: 200),
  //               padding: EdgeInsets.symmetric(
  //                 horizontal: scale.space(18),
  //                 vertical: scale.space(10),
  //               ),
  //               decoration: BoxDecoration(
  //                 color: isSelected ? theme.primaryColor : Colors.white,
  //                 borderRadius: BorderRadius.circular(scale.radius(25)),
  //                 border: Border.all(
  //                   color: isSelected
  //                       ? theme.primaryColor
  //                       : Colors.grey.shade300,
  //                   width: 1.2,
  //                 ),
  //                 boxShadow: isSelected
  //                     ? [
  //                         BoxShadow(
  //                           color: theme.primaryColor.withOpacity(0.4),
  //                           blurRadius: 8,
  //                           offset: const Offset(0, 4),
  //                         ),
  //                       ]
  //                     : [],
  //               ),
  //               child: Text(
  //                 interest.name,
  //                 style: TextStyle(
  //                   color: isSelected
  //                       ? Colors.white
  //                       : theme.colorScheme.onSurface,
  //                   fontWeight: isSelected
  //                       ? FontWeight.bold
  //                       : FontWeight.normal,
  //                 ),
  //               ),
  //             ),
  //           );
  //         }).toList(),
  //       ),
  //     ],
  //   );
  // }

  // /// SUBMIT BUTTON
  // Widget _buildSubmitButton(
  //   FlowmandatoryonboardingState state,
  //   AppScale scale,
  // ) {
  //   final selectedCount = state.data.interests.length;
  //   final canProceed = selectedCount >= 2;

  //   return CustomButton(
  //     label: canProceed ? "أنهيت الاختيار!" : "اختر $selectedCount من 5",
  //     onPressed: canProceed
  //         ? () {
  //             context.read<FlowmandatoryonboardingBloc>().add(
  //               const SubmitStep3Event(),
  //             );
  //           }
  //         : () {},
  //   );
  // }

  // /// TOGGLE
  // void _onToggleInterest(FlowmandatoryonboardingState state, int id) {
  //   final current = List<int>.from(state.data.interests);

  //   if (current.contains(id)) {
  //     current.remove(id);
  //   } else {
  //     current.add(id);
  //   }

  //   context.read<FlowmandatoryonboardingBloc>().add(
  //     UpdateSelectedInterestsEvent(current),
  //   );
  // }
}
