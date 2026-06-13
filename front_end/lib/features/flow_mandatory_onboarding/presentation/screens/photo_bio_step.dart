import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ta3arof/core/utils/function/error_snackbar.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';
import 'package:ta3arof/core/utils/valididation.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/bloc/bloc/flowmandatoryonboarding_bloc.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/custom_input_text.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class PhotoBioStep extends StatefulWidget {
  final VoidCallback onNext;
  const PhotoBioStep({super.key, required this.onNext});

  @override
  State<PhotoBioStep> createState() => _PhotoBioStepState();
}

class _PhotoBioStepState extends State<PhotoBioStep> {
  final TextEditingController _bioController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  File? _avatar;
  bool _showAvatarError = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        _avatar = File(image.path);
        _showAvatarError = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final scale = context.appScale;

    return BlocConsumer<
      FlowmandatoryonboardingBloc,
      FlowmandatoryonboardingState
    >(
      listenWhen: (p, c) =>
          p.isSubmittingStep != c.isSubmittingStep || p.error != c.error,
      listener: (context, state) {
        if (state.isSubmittingStep) {
          LoadingDialog.show(context, title: 'جاري حفظ تقدمي ...');
        } else {
          LoadingDialog.hide(context);
        }

        if (state.error != null) {
          showErrorSnackBar(state.error!, context);
        }

        if (!state.isSubmittingStep &&
            state.currentStep == 2 &&
            state.error == null) {
          widget.onNext.call();
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: scale.space(10)),
              Text(
                "صورتك الشخصية 📸",
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: scale.space(8)),
              Text(
                "الملفات التي تحتوي على صور واضحة\nتحصل على تطابقات أكثر بـ 3 أضعاف!",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),

              SizedBox(height: scale.space(40)),

              _buildImagePicker(theme, scale),

              SizedBox(height: scale.space(40)),

              _buildBioField(theme, scale),

              SizedBox(height: scale.space(50)),

              CustomButton(
                label: "استمرار",
                onPressed: () => _validateAndSubmit(),
              ),

              SizedBox(height: scale.space(20)),
            ],
          ),
        );
      },
    );
  }

  /// IMAGE PICKER
  Widget _buildImagePicker(ThemeData theme, AppScale scale) {
    return GestureDetector(
      onTap: _pickImage,
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.primaryColor.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: scale.radius(75),
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  backgroundImage: _avatar != null ? FileImage(_avatar!) : null,
                  child: _avatar == null
                      ? Icon(
                          Icons.add_a_photo_rounded,
                          size: scale.icon(40),
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: theme.primaryColor,
                child: const Icon(Icons.edit, size: 18, color: Colors.white),
              ),
            ],
          ),
          if (_showAvatarError)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'الصورة مطلوبة',
                style: TextStyle(color: Colors.red.shade400, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  /// BIO FIELD
  Widget _buildBioField(ThemeData theme, AppScale scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "نبذة عني",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: scale.space(10)),
        Form(
          key: _formKey,
          child: InputField(
            controller: _bioController,
            validator: validateBio,
            hint: "أنا شخص أحب السفر والمغامرة...",
            maxLines: 4,
            icon: null,
          ),
        ),
      ],
    );
  }

  /// VALIDATION + SUBMIT
  void _validateAndSubmit() {
    final isBioValid = _formKey.currentState?.validate() ?? false;

    if (_avatar == null) {
      setState(() => _showAvatarError = true);
      return;
    }

    if (!isBioValid) return;

    context.read<FlowmandatoryonboardingBloc>().add(
      SubmitStep2Event(bio: _bioController.text.trim(), avatar: _avatar!),
    );
  }
}
