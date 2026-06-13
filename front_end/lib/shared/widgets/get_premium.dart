import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/glassy_button.dart';

class GetPremium extends StatefulWidget {
  const GetPremium({super.key, required this.screenWidth, required this.theme});

  final double screenWidth;
  final ThemeData theme;

  @override
  State<GetPremium> createState() => _GetPremiumState();
}

class _GetPremiumState extends State<GetPremium> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      width: widget.screenWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            widget.theme.colorScheme.tertiary.withValues(alpha: 0.3),
            widget.theme.colorScheme.tertiary,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.transparent,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.diamond_outlined, color: widget.theme.primaryColor),
          SizedBox(width: 14),
          Text(
            "Go Premium",
            style: widget.theme.textTheme.headlineMedium?.copyWith(),
          ),
          Spacer(),
          GlassyButton(
            label: 'Unlock Features',
            onPressed: () {
              //   Functions.showPremiumFeatures(context);
            },
          ),
        ],
      ),
    );
  }
}
