import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/core/utils/valididation.dart';
import 'package:ta3arof/features/auth/reset_password/presentation/bloc/bloc/resetpassword_bloc.dart';
import 'package:ta3arof/features/auth/reset_password/presentation/widgets/otp.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/background.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_input_text.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
import 'package:ta3arof/shared/widgets/logo.dart';
import 'package:ta3arof/shared/widgets/opacity_layer.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  // التحكم في التنقل بين الصفحات
  final PageController _pageController = PageController();

  // منع السحب اليدوي
  final ScrollPhysics _physics = const NeverScrollableScrollPhysics();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appScale = context.appScale;
    return BlocProvider(
      create: (context) => sl<ResetpasswordBloc>(),
      child: BlocListener<ResetpasswordBloc, ResetpasswordState>(
        listener: (context, state) {
          if (state.status == ResetPasswordStatus.loading) {
            LoadingDialog.show(context);
          }
          if (state.status != ResetPasswordStatus.loading) {
            LoadingDialog.hide(context);
          }
          if (state.status == ResetPasswordStatus.otpSent) {
            _goToNextPage(); // ننتقل لصفحة الـ OTP
          } else if (state.status == ResetPasswordStatus.otpVerified) {
            _goToNextPage(); // ننتقل لصفحة كلمة المرور الجديدة
          } else if (state.status == ResetPasswordStatus.success) {
            AppAlerts.showMyToast(context, "تم تغيير كلمة المرور بنجاح", false);
            context.go(AppScreensKeys.loginScreen); // العودة لتسجيل الدخول
          } else if (state.status == ResetPasswordStatus.failure) {
            AppAlerts.showMyToast(context, state.errorMessage!, true);
          }
        },

        child: Scaffold(
          // appBar: AppBar(
          //   leading:
          // IconButton(
          //     icon: const Icon(Icons.arrow_back_ios_new),
          //     onPressed: () {
          //       // العودة للصفحة السابقة بدلاً من إغلاق الشاشة
          //       if (_pageController.page == 0) {
          //         Navigator.pop(context);
          //       } else {
          //         _pageController.previousPage(
          //           duration: const Duration(milliseconds: 300),
          //           curve: Curves.easeInOut,
          //         );
          //       }
          //     },
          //   ),
          // ),
          body: Stack(
            children: [
              const Background(),
              const OpacityLayer(),
              PageView(
                controller: _pageController,
                physics: _physics,
                children: [
                  BuildEmailStep(theme: theme, appScale: appScale),

                  BuildOtpStep(theme: theme, appScale: appScale),

                  BuildNewPasswordStep(theme: theme, appScale: appScale),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- واجهات الصفحات ---

  void _goToNextPage() {
    FocusNode().unfocus();

    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}

class BuildEmailStep extends StatefulWidget {
  final ThemeData theme;
  final AppScale appScale;
  const BuildEmailStep({
    super.key,
    required this.theme,
    required this.appScale,
  });

  @override
  State<BuildEmailStep> createState() => _BuildEmailStepState();
}

class _BuildEmailStepState extends State<BuildEmailStep> {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return ResponsiveScreen(
      builder: (context, deviceInfo) {
        // نحدد العرض بناءً على نوع الجهاز
        double containerWidth = deviceInfo.screenWidth;
        if (deviceInfo.deviceType == DeviceType.desktop) {
          containerWidth = 500; // عرض ثابت وأنيق للديكستوب
        } else if (deviceInfo.deviceType == DeviceType.tablet) {
          containerWidth =
              deviceInfo.screenWidth * 0.7; // 70% من الشاشة للتابلت
        }
        return Padding(
          padding: EdgeInsets.all(widget.appScale.space(16)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Logo(),
                Container(
                  width: containerWidth,
                  padding: EdgeInsets.all(widget.appScale.space(20)),
                  margin: EdgeInsets.symmetric(
                    vertical: widget.appScale.space(20),
                  ),
                  decoration: BoxDecoration(
                    color: widget.theme.cardColor,
                    borderRadius: BorderRadius.circular(
                      widget.appScale.radius(12),
                    ),
                    boxShadow: [
                      if (deviceInfo.deviceType != DeviceType.mobile)
                        const BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                    ],
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "أدخل بريدك الإلكتروني المسجل لنقوم بإرسال رمز التحقق",
                          style: widget.theme.textTheme.headlineMedium,
                        ),
                        SizedBox(height: widget.appScale.space(24)),

                        // حقل البريد
                        InputField(
                          controller: emailController,
                          hint: context.appLocale.email,
                          icon: Icons.email_outlined,
                          validator: validateEmail,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.appScale.space(
                              AppConstantce.padding,
                            ),
                          ),
                          child: CustomButton(
                            // يمكنك تعطيل الزر أثناء التحميل لمنع الضغط المتكرر
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<ResetpasswordBloc>().add(
                                  SendOtpEvent(emailController.text.trim()),
                                );
                              }
                            },
                            label: 'ارسال الرمز',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class BuildOtpStep extends StatefulWidget {
  final ThemeData theme;
  final AppScale appScale;
  const BuildOtpStep({super.key, required this.theme, required this.appScale});

  @override
  State<BuildOtpStep> createState() => _BuildOtpStepState();
}

class _BuildOtpStepState extends State<BuildOtpStep> {
  final TextEditingController otp = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreen(
      builder: (context, deviceInfo) {
        // نحدد العرض بناءً على نوع الجهاز
        double containerWidth = deviceInfo.screenWidth;
        if (deviceInfo.deviceType == DeviceType.desktop) {
          containerWidth = 500; // عرض ثابت وأنيق للديكستوب
        } else if (deviceInfo.deviceType == DeviceType.tablet) {
          containerWidth =
              deviceInfo.screenWidth * 0.7; // 70% من الشاشة للتابلت
        }
        return Padding(
          padding: EdgeInsets.all(widget.appScale.space(16)),

          child: SingleChildScrollView(
            child: Column(
              children: [
                const Logo(),

                Container(
                  width: containerWidth,
                  padding: EdgeInsets.all(widget.appScale.space(20)),
                  margin: EdgeInsets.symmetric(
                    vertical: widget.appScale.space(20),
                  ),
                  decoration: BoxDecoration(
                    color: widget.theme.cardColor,
                    borderRadius: BorderRadius.circular(
                      widget.appScale.radius(12),
                    ),
                    boxShadow: [
                      if (deviceInfo.deviceType != DeviceType.mobile)
                        const BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                    ],
                  ),
                  child: BlocBuilder<ResetpasswordBloc, ResetpasswordState>(
                    builder: (context, state) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [Otp()],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class BuildNewPasswordStep extends StatefulWidget {
  final ThemeData theme;
  final AppScale appScale;
  const BuildNewPasswordStep({
    super.key,
    required this.theme,
    required this.appScale,
  });

  @override
  State<BuildNewPasswordStep> createState() => _BuildNewPasswordStepState();
}

class _BuildNewPasswordStepState extends State<BuildNewPasswordStep> {
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreen(
      builder: (context, deviceInfo) {
        // نحدد العرض بناءً على نوع الجهاز
        double containerWidth = deviceInfo.screenWidth;
        if (deviceInfo.deviceType == DeviceType.desktop) {
          containerWidth = 500; // عرض ثابت وأنيق للديكستوب
        } else if (deviceInfo.deviceType == DeviceType.tablet) {
          containerWidth =
              deviceInfo.screenWidth * 0.7; // 70% من الشاشة للتابلت
        }
        return Padding(
          padding: EdgeInsets.all(widget.appScale.space(16)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Logo(),

                Container(
                  width: containerWidth,
                  padding: EdgeInsets.all(widget.appScale.space(20)),
                  margin: EdgeInsets.symmetric(
                    vertical: widget.appScale.space(20),
                  ),
                  decoration: BoxDecoration(
                    color: widget.theme.cardColor,
                    borderRadius: BorderRadius.circular(
                      widget.appScale.radius(12),
                    ),
                    boxShadow: [
                      if (deviceInfo.deviceType != DeviceType.mobile)
                        const BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                    ],
                  ),
                  child: BlocBuilder<ResetpasswordBloc, ResetpasswordState>(
                    builder: (context, state) => Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "قم بتعيين كلمة مرور قوية وجديدة",
                            style: widget.theme.textTheme.headlineMedium,
                          ),
                          SizedBox(height: widget.appScale.space(24)),

                          // حقل البريد
                          InputField(
                            controller: passController,
                            hint: "كلمة المرور الجديدة",
                            icon: Icons.lock_outline,
                            obscureText: true,
                            validator: validatePassword,
                          ),
                          InputField(
                            controller: confirmPassController,
                            hint: "تأكيد كلمة المرور",
                            obscureText: true,
                            icon: Icons.lock_outline,
                            validator: validatePassword,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: context.appScale.space(
                                AppConstantce.padding,
                              ),
                            ),
                            child: CustomButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  if (passController.text.trim() ==
                                      confirmPassController.text.trim()) {
                                    context.read<ResetpasswordBloc>().add(
                                      ConfirmResetEvent(
                                        state.email,
                                        state.otp,
                                        passController.text.trim(),
                                        confirmPassController.text.trim(),
                                      ),
                                    );
                                  } else {
                                    AppAlerts.showToast(
                                      context,
                                      'كلمتا المرور غير متوافقتين',
                                    );
                                  }
                                }
                              },
                              label: "تأكيد",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
