import 'package:flutter/material.dart';
import 'package:ta3arof/core/utils/function/error_snackbar.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/widgets/validate_dialog.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/utils/valididation.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_input_text.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class UserInfoStep extends StatefulWidget {
  final VoidCallback onNext;
  const UserInfoStep({super.key, required this.onNext});

  @override
  State<UserInfoStep> createState() => _InfoDataStepState();
}

class _InfoDataStepState extends State<UserInfoStep> {
  DateTime? _selectedDate;
  String _selectedGender = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  void _handleSubmit() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid || _selectedGender.isEmpty || _selectedDate == null) {
      showErrorDialog(context, 'برجى أكمال المعلومات بدقة');
      return;
    }

    context.read<FlowmandatoryonboardingBloc>().add(
      SubmitStep1Event(
        name: nameController.text.trim(),
        gender: _selectedGender,
        birthdate: _selectedDate!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = context.appScale;
    final theme = context.theme;

    return BlocConsumer<
      FlowmandatoryonboardingBloc,
      FlowmandatoryonboardingState
    >(
      listenWhen: (p, c) =>
          p.isSubmittingStep != c.isSubmittingStep ||
          p.error != c.error ||
          p.currentStep != c.currentStep,
      listener: (context, state) {
        if (state.isSubmittingStep) {
          LoadingDialog.show(context, title: 'جاري حفظ تقدمي ...');
        } else {
          LoadingDialog.hide(context);
        }

        if (state.error != null) {
          showErrorSnackBar(state.error!, context);
        }

        /// الانتقال للخطوة التالية فقط بعد نجاح حقيقي
        if (!state.isSubmittingStep &&
            state.error == null &&
            state.currentStep == 1) {
          widget.onNext.call();
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "لنبدأ بالأساسيات 👋",
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: scale.space(8)),
                Text(
                  "أخبرنا القليل عن نفسك لتجد شريكك المثالي",
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: scale.space(35)),

                /// الاسم
                InputField(
                  hint: 'ما هو اسمك؟',
                  controller: nameController,
                  icon: Icons.badge_outlined,
                  validator: validateName,
                ),

                SizedBox(height: scale.space(25)),

                _buildSectionTitle("متى ولدت؟", theme),
                SizedBox(height: scale.space(10)),
                _buildDatePicker(theme, scale),

                SizedBox(height: scale.space(25)),

                _buildSectionTitle("الجنس", theme),
                SizedBox(height: scale.space(12)),
                _buildGenderSelector(scale, theme),

                SizedBox(height: scale.space(40)),

                CustomButton(label: 'استمرار', onPressed: _handleSubmit),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGenderSelector(AppScale scale, ThemeData theme) {
    return Row(
      children: [
        _genderCard("ذكر", Icons.male, "male", scale, theme),
        SizedBox(width: scale.space(15)),
        _genderCard("أنثى", Icons.female, "female", scale, theme),
      ],
    );
  }

  Widget _genderCard(
    String label,
    IconData icon,
    String value,
    AppScale scale,
    ThemeData theme,
  ) {
    final isSelected = _selectedGender == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedGender = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: EdgeInsets.symmetric(vertical: scale.space(16)),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.primaryColor
                : Colors.white.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(scale.radius(15)),
            border: Border.all(
              color: theme.primaryColor.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : theme.primaryColor,
                size: scale.icon(30),
              ),
              SizedBox(height: scale.space(8)),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker(ThemeData theme, AppScale scale) {
    return InkWell(
      onTap: _pickDate,
      borderRadius: BorderRadius.circular(scale.radius(15)),
      child: Container(
        padding: EdgeInsets.all(scale.space(16)),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(scale.radius(15)),
          border: Border.all(color: theme.primaryColor.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_month_outlined, color: theme.primaryColor),
            SizedBox(width: scale.space(12)),
            Text(
              _selectedDate == null
                  ? "اختر تاريخ ميلادك"
                  : "${_selectedDate!.toLocal()}".split(' ')[0],
              style: TextStyle(
                color: _selectedDate == null ? Colors.black38 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: theme.colorScheme.onSurface,
      ),
    );
  }

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }
}
