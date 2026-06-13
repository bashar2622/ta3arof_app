import 'package:flutter/material.dart';

import 'package:ta3arof/shared/widgets/animation.dart';

class AuthTailPart extends StatelessWidget {
  const AuthTailPart({
    super.key,
    required this.onPressed,
    this.fontScale = 1.0,
    required this.title1,
    required this.title2,
  });
  final String title1;
  final String title2;
  final double fontScale;
  final Function onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SlideFromLeft(
      child: FittedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$title1\t', style: theme.textTheme.titleSmall!),
            InkWell(
              onTap: () {
                onPressed.call();
              },
              child: Text(
                title2,
                style: theme.textTheme.titleSmall!.copyWith(
                  color: theme.colorScheme.tertiary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
