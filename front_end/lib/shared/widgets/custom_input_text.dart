import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/animation.dart';

class InputField extends StatefulWidget {
  const InputField({
    super.key,
    required this.hint,
    required this.controller,
    this.validator,
    required this.icon,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  final String hint;
  final IconData? icon;
  final int maxLines;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    // استخدام الـ Extension لجعل الكود أنظف
    final theme = context.theme;
    final scale = context.appScale;

    return SlideFromLeft(
      // الأنيميشن الخاص بك
      child: TextFormField(
        maxLines: widget.maxLines,
        controller: widget.controller,
        obscureText: _isObscured,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: theme.textTheme.bodyMedium,
        selectionControls: MaterialTextSelectionControls(),
        cursorColor: ColorsPalette.primaryColor,
        decoration: InputDecoration(
          // استخدام prefixIcon يعطي شكلاً أكثر احترافيcة
          prefixIcon: widget.icon == null
              ? null
              : Icon(widget.icon, size: scale.icon(22)),
          hintText: widget.hint,

          // الاعتماد على ثيم التطبيق الموحد
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _isObscured ? Icons.visibility_off : Icons.visibility,
                    size: scale.icon(22),
                  ),
                  onPressed: () => setState(() => _isObscured = !_isObscured),
                )
              : null,

          // تأكد من ضبط هذه القيم في ThemeData لتكون موحدة
          contentPadding: EdgeInsets.symmetric(
            horizontal: scale.space(15),
            vertical: scale.space(12),
          ),
        ),
      ),
    );
  }
}
