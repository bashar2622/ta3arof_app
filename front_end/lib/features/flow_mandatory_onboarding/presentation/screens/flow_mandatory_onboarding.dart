import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/screens/interests_step.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/screens/photo_bio_step.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/screens/user_info_step.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/screens/user_location_step.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/widgets/welcome_dioalog.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/background.dart';
import 'package:ta3arof/shared/widgets/opacity_layer.dart';

class FlowMandatoryOnboarding extends StatelessWidget {
  final int startingIndex;
  const FlowMandatoryOnboarding({super.key, this.startingIndex = 0});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<FlowmandatoryonboardingBloc>(),
      child: Scaffold(
        // استخدمنا Stack لعرض الخلفية الثابتة خلف كل الصفحات
        body: Stack(
          children: [
            const Background(),
            const OpacityLayer(),
            SafeArea(child: FlowChartBody(startingIndex: startingIndex)),
          ],
        ),
      ),
    );
  }
}

class FlowChartBody extends StatefulWidget {
  final int startingIndex;
  const FlowChartBody({super.key, required this.startingIndex});
  @override
  State<FlowChartBody> createState() => _FlowChartBodyState();
}

class _FlowChartBodyState extends State<FlowChartBody> {
  late final PageController _controller;
  late int _currentIndex;
  late final List<Widget> _steps;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.startingIndex;
    _controller = PageController(initialPage: _currentIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      handleWelcomeSequence(context);
    });
    _steps = [
      UserInfoStep(onNext: next),
      PhotoBioStep(onNext: next),
      InterestsStep(onNext: next),
      LocationStep(onNext: next),
    ];
  }

  void next() {
    if (_currentIndex < _steps.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutQuart,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    //context.go(AppScreensKeys.mainScreen);
  }

  @override
  Widget build(BuildContext context) {
    final scale = context.appScale;
    final theme = context.theme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale.space(20)),
      child: Column(
        children: [
          const SizedBox(height: 10),
          _buildSegmentedProgress(scale, theme),
          const SizedBox(height: 20),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemCount: _steps.length,
              itemBuilder: (_, index) {
                return AnimatedOpacity(
                  duration: const Duration(milliseconds: 400),
                  opacity: _currentIndex == index ? 1.0 : 0.0,
                  child: _steps[_currentIndex],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedProgress(AppScale scale, ThemeData theme) {
    return Row(
      children: List.generate(_steps.length, (index) {
        // المنطق هنا:
        // إذا كان index أقل من _currentIndex -> الخطوة مكتملة
        // إذا كان index يساوي _currentIndex -> الخطوة الحالية (تنبض أو بلون مميز)
        bool isCompleted = index < _currentIndex;
        bool isCurrent = index == _currentIndex;

        return Expanded(
          child: AnimatedContainer(
            duration: Duration(
              milliseconds: 600 + (index * 200),
            ), // سرعة متغيرة تعطي تأثير تتابعي
            curve: Curves.easeInOut,
            margin: EdgeInsets.symmetric(horizontal: scale.space(4)),
            height: scale.space(6),
            decoration: BoxDecoration(
              color: isCompleted || isCurrent
                  ? theme.primaryColor
                  : theme.primaryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(scale.radius(10)),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: theme.primaryColor.withValues(alpha: 0.4),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
