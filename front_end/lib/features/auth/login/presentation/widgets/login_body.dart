import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/valididation.dart';
import 'package:ta3arof/features/auth/login/presentation/widgets/login_button.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/auth_tail_part.dart';

import 'package:ta3arof/shared/widgets/custom_input_text.dart';

import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocale = context.appLocale;
    final theme = Theme.of(context);
    final appScale = context.appScale;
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
        return Center(
          child: SingleChildScrollView(
            child: Container(
              width: containerWidth,
              padding: EdgeInsets.all(appScale.space(20)),
              margin: EdgeInsets.symmetric(vertical: appScale.space(20)),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(appScale.radius(12)),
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
                      '👋${context.appLocale.loginTitle}',
                      style: theme.textTheme.headlineMedium,
                    ),
                    SizedBox(height: appScale.space(24)),

                    // حقل البريد
                    InputField(
                      controller: emailController,
                      hint: context.appLocale.email,
                      icon: Icons.email_outlined,
                      validator: validateEmail,
                    ),

                    SizedBox(height: appScale.space(16)),

                    // حقل كلمة المرور
                    InputField(
                      controller: passwordController,
                      hint: context.appLocale.Password,
                      icon: Icons.lock_outline,
                      obscureText: true,
                      validator: validatePassword,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: appScale.space(12),
                      ),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                            context.push(AppScreensKeys.resetPasswordScreen);
                          },
                          child: Text(
                            'هل نسيت كلمة السر ؟',
                            style: theme.textTheme.bodySmall!.copyWith(
                              color: ColorsPalette.fourthColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: appScale.space(12)),
                    // زر تسجيل الدخول
                    LoginButton(
                      email: emailController,
                      password: passwordController,
                      formKey: formKey,
                    ),
                    AuthTailPart(
                      onPressed: () {
                        context.go(AppScreensKeys.signUpScreen);
                      },
                      title1: appLocale.dotNothaveAnAccount,
                      title2: appLocale.signUp,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

//
