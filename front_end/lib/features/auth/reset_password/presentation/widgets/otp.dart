import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_kit/flutter_otp_kit.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/features/auth/reset_password/presentation/bloc/bloc/resetpassword_bloc.dart';

class Otp extends StatelessWidget {
  const Otp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetpasswordBloc, ResetpasswordState>(
      builder: (context, state) => OtpKit(
        title: 'التحقق من الايميل',
        subtitle: 'تم إرسال الرمز إلى ${Functions.hashEmail(state.email)}',
        fieldCount: 6,

        // Modern field styling
        fieldConfig: OtpFieldConfig.preset(OtpFieldPreset.underlined),

        // Smooth animations
        animationConfig: OtpAnimationConfig(
          enableAnimation: true,

          fieldFillAnimationType: FieldFillAnimationType.scale,
          errorFieldAnimationType: ErrorFieldAnimationType.bounce,
        ),
        textDirection: TextDirection.ltr, // or TextDirection.ltr
        // Colors and theming
        primaryColor: ColorsPalette.primaryColor,
        successColor: Colors.green,
        errorColor: Colors.red,

        // SMS Autofill
        smsConfig: OtpSmsConfig(
          enableSmsAutofill: true,
          enableSmartAuth: true,
          enableSmsRetrieverAPI: true, // Android
          enableSmsUserConsentAPI: true, // Android
        ),
        // Security features
        securityConfig: OtpSecurityConfig(
          enableRateLimiting: true,
          maxAttemptsPerMinute: 3,
          maxAttemptsPerHour: 15,
          lockoutDuration: Duration(minutes: 10),
          enableBiometricIntegration: true,
          enableAuditLogging: true,
        ),
        // Performance optimization
        performanceConfig: OtpPerformanceConfig(
          enableLazyLoading: true,
          enableMemoryOptimization: true,
          enableAnimationPooling: true,
          enablePerformanceMonitoring: true,
        ),
        buttonText: 'التحقق',
        resendText: 'اعادة ارسال الرمز',

        errorConfig: OtpErrorConfig(
          maxErrorRetries: 3,
          enableFieldLockout: true,
          clearFieldsOnError: true,
          enableHapticFeedbackOnError: true,
        ),
        enableInteractiveSelection: true,
        unfocusOnTapOutside: true,
        onVerify: (otp) async {
          context.read<ResetpasswordBloc>().add(
            VerifyOtpEvent(state.email, otp),
          );
          return true;
        },
        onResend: () {},
      ),
    );
  }
}
