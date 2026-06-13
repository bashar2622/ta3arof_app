import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/utils/function/error_snackbar.dart';
import 'package:ta3arof/features/auth/register/domain/entities/register_entity.dart';
import 'package:ta3arof/features/auth/register/presentation/bloc/signup_cubit.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class SignupButton extends StatelessWidget {
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController password2;

  final GlobalKey<FormState> formKey;
  const SignupButton({
    super.key,
    required this.email,
    required this.password2,
    required this.password,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final appLocale = context.appLocale;
    return BlocConsumer<SignupCubit, SignupState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {
        if (state is! SignupLoadingState) {
          LoadingDialog.hide(context);
        }
        if (state is SignupLoadingState) {
          LoadingDialog.show(context);
        } else if (state is SignupFailureState) {
          AppAlerts.showMyToast(context, state.message, true);
        } else if (state is SignupOfflineState) {
          AppAlerts.showMyToast(context, state.message, true);
        } else if (state is SignupSuccessState) {}
      },
      builder: (context, state) {
        return CustomButton(
          label: appLocale.signUp,
          onPressed: state is SignupLoadingState
              ? () {}
              : () => _onSignupPressed(context),
        );
      },
    );
  }

  void _onSignupPressed(BuildContext context) {
    if (formKey.currentState!.validate()) {
      FocusNode().unfocus();
      if (password.text.toString() == password2.text.toString()) {
        context.read<SignupCubit>().register(
          registerEntity: RegisterEntity(
            passwordConfirmed: password2.text.trim(),
            email: email.text.trim(),
            password: password.text.trim(),
          ),
        );
      }
    }
  }
}
