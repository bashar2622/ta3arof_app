import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/animation.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    this.width = double.infinity,
    this.backgroundColor,
    this.textColor = ColorsPalette.whaiteColor,
    required this.onPressed,
    this.borderColor,
  });

  final String label;
  final Color? backgroundColor;
  final double width;
  final Color? textColor;
  final Color? borderColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appScale = context.appScale;
    return ScaleIn(
      child: ScaleOnTap(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: Functions.buttonWidthConstraint(
              MediaQuery.of(context).size.width,
            ),
          ),
          width: width,
          padding: EdgeInsets.all(appScale.space(AppConstantce.padding * 0.4)),
          decoration: BoxDecoration(
            color: backgroundColor,
            gradient: backgroundColor == null
                ? LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      ColorsPalette.primaryColor,
                      ColorsPalette.secondColor,
                    ],
                  )
                : null,
            borderRadius: BorderRadius.circular(
              appScale.radius(AppConstantce.borderRadius),
            ),
            border: borderColor != null
                ? Border.all(color: borderColor!, width: 2)
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.headlineSmall!.copyWith(
                color: ColorsPalette.whaiteColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
