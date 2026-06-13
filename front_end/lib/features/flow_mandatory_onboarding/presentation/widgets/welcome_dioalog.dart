import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/shared/widgets/logo.dart';

void handleWelcomeSequence(BuildContext context) {
  final step = context.read<AuthBloc>().state.maybeWhen(
    authenticated: (step, plan) => step,
    orElse: () => 0,
  );

  if (step == 0) {
    // 2. اظهر الـ Dialog الاحتفالي
    _showModernDialog(
      context: context,
      title: "أهلاً بك يا بطل! 🌟",
      subtitle:
          "سعيدون بانضمامك إلينا. لنقم بإعداد بروفايلك في ثوانٍ لنبدأ الرحلة.",
      buttonText: "ابدأ الآن",
    );
  } else {
    // مستخدم عائد، اظهر رسالة ترحيب عادية بدون مفرقعات
    _showModernDialog(
      context: context,
      title: "مرحباً بك مجدداً! 👋",
      subtitle: "اشتقنا لك! دعنا نكمل ما بدأناه لنفتح لك كامل ميزات التطبيق.",
      buttonText: "إكمال الخطوات",
    );
  }
}

void _showModernDialog({
  required BuildContext context,
  required String title,
  required String subtitle,
  required String buttonText,
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: '',

    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) => const SizedBox(),
    transitionBuilder: (context, anim1, anim2, child) {
      return PopScope(
        canPop: false,
        child: Transform.scale(
          scale: anim1.value,
          child: Opacity(
            opacity: anim1.value,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              elevation: 10,
              backgroundColor: Colors.white,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Colors.blue.shade50.withValues(alpha: 0.5),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // شعار التطبيق مع حركة بسيطة
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Logo(), // اللوجو الخاص بك
                    ),
                    const SizedBox(height: 20),

                    // العنوان بخط عريض
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // الوصف بخط ناعم
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // الزر بتصميم حديث (Rounded & Gradient)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(
                              context,
                            ).primaryColor.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          buttonText,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
