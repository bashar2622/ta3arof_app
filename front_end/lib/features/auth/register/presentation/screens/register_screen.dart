import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/features/auth/register/presentation/bloc/signup_cubit.dart';
import 'package:ta3arof/features/auth/register/presentation/widgets/signup_body.dart';

import 'package:ta3arof/shared/widgets/background.dart';

import 'package:ta3arof/shared/widgets/logo.dart';
import 'package:ta3arof/shared/widgets/opacity_layer.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _SignUpState();
}

class _SignUpState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignupCubit>(),
      child: SignupHandle(),
    );
  }
}

class SignupHandle extends StatefulWidget {
  const SignupHandle({super.key});

  @override
  State<SignupHandle> createState() => _SignupHandleState();
}

class _SignupHandleState extends State<SignupHandle> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Background(),
          const OpacityLayer(),
          ResponsiveScreen(
            builder: (context, deviceInfo) {
              if (deviceInfo.deviceType == DeviceType.mobile) {
                return SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [Logo(), SignUpBody()],
                  ),
                );
              } else {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: const SignUpBody()),
                    Expanded(child: const Logo()),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
