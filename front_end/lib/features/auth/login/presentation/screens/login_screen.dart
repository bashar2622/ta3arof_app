import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/features/auth/login/presentation/bloc/login_cubit.dart';
import 'package:ta3arof/features/auth/login/presentation/widgets/login_body.dart';
import 'package:ta3arof/shared/widgets/background.dart';
import 'package:ta3arof/shared/widgets/logo.dart';
import 'package:ta3arof/shared/widgets/opacity_layer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: LoginHandle(),
    );
  }
}

class LoginHandle extends StatelessWidget {
  const LoginHandle({super.key});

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
                    children: [const Logo(), LoginBody()],
                  ),
                );
              } else {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: const LoginBody()),
                    Expanded(child: const Logo(scale: 0.3)),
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
