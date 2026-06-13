import 'package:flutter/material.dart';
import 'package:ta3arof/core/utils/responsive/device_info.dart';
import 'package:ta3arof/core/utils/responsive/responsive.dart';

class ResponsiveScreen extends StatelessWidget {
  final double padding;
  final Widget Function(BuildContext context, DeviceInfo deviceInfo) builder;
  const ResponsiveScreen({super.key, required this.builder, this.padding = 8});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // نأخذ الـ MediaQuery فقط لمعرفة الـ Orientation والـ DeviceType العام
        final mediaQueryData = MediaQuery.of(context);
        final currentWidth = constraints.maxWidth;

        final deviceInfo = DeviceInfo(
          deviceType: Responsive.getDeviceType(currentWidth),
          orientation: mediaQueryData.orientation,
          // التعديل هنا: استخدمنا constraints بدلاً من mediaQueryData.size
          screenWidth: currentWidth,
          screenHeight: constraints.maxHeight,
        );

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: builder(context, deviceInfo),
          ),
        );
      },
    );
  }
}
