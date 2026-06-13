import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/features/auth/login/domain/entities/login_entity.dart';
import 'package:ta3arof/features/auth/login/presentation/bloc/login_cubit.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class LoginButton extends StatelessWidget {
  final TextEditingController email;
  final TextEditingController password;
  final GlobalKey<FormState> formKey;

  const LoginButton({
    super.key,

    required this.email,
    required this.password,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final appLocale = context.appLocale;

    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {
        // أي حالة غير التحميل تعني أننا يجب أن نغلق الـ Dialog إذا كان مفتوحاً
        if (state is! LoginLoadingState) {
          LoadingDialog.hide(context);
        }
        if (state is LoginLoadingState) {
          LoadingDialog.show(context);
        } else if (state is LoginFailureState) {
          AppAlerts.showMyToast(context, state.message, true);
        } else if (state is LoginOfflineState) {
          AppAlerts.showMyToast(context, state.message, true);
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.appScale.space(AppConstantce.padding),
          ),
          child: CustomButton(
            // يمكنك تعطيل الزر أثناء التحميل لمنع الضغط المتكرر
            onPressed: state is LoginLoadingState
                ? () {}
                : () => _onLoginPressed(context),
            label: appLocale.logIn,
          ),
        );
      },
    );
  }

  void _onLoginPressed(BuildContext context) {
    if (formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      context.read<LoginCubit>().login(
        loginParam: LoginEntity(
          email: email.text.trim(),
          password: password.text.trim(),
        ),
      );
    }
  }
}
