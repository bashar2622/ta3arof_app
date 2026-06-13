import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/core/utils/valididation.dart';
import 'package:ta3arof/features/auth/register/presentation/widgets/signup_button.dart';
import 'package:ta3arof/features/l10n/app_localizations.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/auth_tail_part.dart';
import 'package:ta3arof/shared/widgets/custom_input_text.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmedPassword = TextEditingController();
  TextEditingController name = TextEditingController();
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    confirmedPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocale = AppLocalizations.of(context)!;
    final cs = Theme.of(context);
    final appScale = context.appScale;
    return ResponsiveScreen(
      builder: (context, deviceInfo) {
        double containerWidth = deviceInfo.screenWidth;
        if (deviceInfo.deviceType == DeviceType.desktop) {
          containerWidth = 500; // عرض ثابت وأنيق للديكستوب
        } else if (deviceInfo.deviceType == DeviceType.tablet) {
          containerWidth = deviceInfo.screenWidth * 0.7;
        } // 70% من الشاشة للتابلت

        return Center(
          child: SingleChildScrollView(
            child: Container(
              width: containerWidth,
              padding: EdgeInsets.all(context.appScale.space(20)),
              margin: EdgeInsets.symmetric(
                vertical: context.appScale.space(20),
              ),
              decoration: BoxDecoration(
                color: context.theme.cardColor,
                borderRadius: BorderRadius.circular(
                  context.appScale.radius(12),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          appLocale.SignUpTitle,
                          style: cs.textTheme.headlineMedium,
                        ),
                        Text("👋", style: cs.textTheme.headlineMedium),
                      ],
                    ),
                    SizedBox(height: appScale.space(8)),
                    Text(appLocale.SignUpDesc, style: cs.textTheme.bodyMedium),
                    SizedBox(height: appScale.space(20)),
                    InputField(
                      icon: Icons.email,
                      hint: appLocale.email,
                      validator: validateEmail,
                      controller: email,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: appScale.space(AppConstantce.padding * 0.5),
                      ),
                      child: InputField(
                        icon: Icons.lock,
                        obscureText: true,

                        validator: validatePassword,
                        hint: appLocale.Password,
                        controller: password,
                      ),
                    ),
                    InputField(
                      icon: Icons.lock,
                      obscureText: true,

                      validator: validatePassword,
                      hint: appLocale.passwordConfirmed,
                      controller: confirmedPassword,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: appScale.space(AppConstantce.padding),
                      ),
                      child: SignupButton(
                        email: email,
                        password2: confirmedPassword,
                        password: password,
                        formKey: formKey,
                      ),
                    ),
                    AuthTailPart(
                      onPressed: () {
                        context.go(AppScreensKeys.loginScreen);
                      },
                      title1: appLocale.haveAnAccount,
                      title2: appLocale.logIn,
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
