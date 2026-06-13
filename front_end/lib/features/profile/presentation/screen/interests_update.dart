import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
import 'package:ta3arof/shared/widgets/shared/interests/button.dart';
import 'package:ta3arof/shared/widgets/shared/interests/interests_selector_view.dart';
import 'package:ta3arof/shared/widgets/shared/interests/interests_shimmer.dart';

class InterestsUpdate extends StatefulWidget {
  final ProfileBloc bloc;
  final List<InterestModel> interests;
  const InterestsUpdate({
    super.key,
    required this.bloc,
    required this.interests,
  });

  @override
  State<InterestsUpdate> createState() => _InterestsUpdateState();
}

class _InterestsUpdateState extends State<InterestsUpdate> {
  late List<int> currentList;
  @override
  void initState() {
    super.initState();
    widget.bloc.add(FetchInterestsEvent());
    currentList = widget.interests.map((e) => e.id).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final scale = context.appScale;
    return BlocProvider.value(
      value: widget.bloc,
      child: Scaffold(
        appBar: AppBar(title: Text('تحديث الاهتمامات')),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.updateInterstsStatus == UpdateInterstsStatus.loading) {
              LoadingDialog.show(context);
            }

            // 2. حالة النجاح (showMyToast الفخم)
            if (state.updateInterstsStatus == UpdateInterstsStatus.success) {
              LoadingDialog.hide(context);
              AppAlerts.showMyToast(context, "تم حفظ بياناتك يا بطل! ✅", false);
              widget.bloc.add(FetchProfileEvent());
              context.pop();
            }
            // 3. حالة الخطأ (showMyToast الأحمر)
            if (state.updateInterstsStatus == UpdateInterstsStatus.failure) {
              LoadingDialog.hide(context);
              AppAlerts.showMyToast(
                context,
                state.errorMessage ?? "حدث خطأ غير متوقع",
                true,
              );
            }
          },
          builder: (context, state) {
            final bool canProceed = currentList.length >= 2;

            return state.interestsStatus == InterestsStatus.loading
                ? InterestsStepShimmer(theme: theme)
                : state.interestsStatus == InterestsStatus.failure
                ? AppEmptyState(
                    title: "المكان هادئ هنا!",
                    message: "حدث مشكلة أثناء تحميل البيانات",
                    icon: Icons.people_outline_rounded,
                    buttonText: "تحديث",
                    onAction: () => widget.bloc.add(FetchInterestsEvent()),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: InterestsSelectorView(
                          allInterests:
                              state.availableInterests ?? [], // جاية من البلوك
                          selectedIds: currentList,
                          //state.data.interests, // جاية من البلوك
                          scale: scale,
                          theme: theme,
                          onToggle: (id) {
                            // هون منعمل الـ Logic تبعنا:
                            setState(() {
                              if (currentList.contains(id)) {
                                currentList.remove(id);
                              } else {
                                currentList.add(id);
                              }
                            });
                            // نرسل الحدث للبلوك
                          },
                        ),
                      ),
                      SizedBox(height: scale.space(20)),

                      buildSubmitButton(
                        canProceed: canProceed,
                        context: context,
                        onSubmit: () {
                          widget.bloc.add(UpdateInterestsEvent(currentList));
                        },
                      ),
                      SizedBox(height: scale.space(10)),
                    ],
                  );
          },
        ),
      ),
    );
  }
}
