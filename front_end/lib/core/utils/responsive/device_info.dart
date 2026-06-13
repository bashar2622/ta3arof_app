import 'package:flutter/material.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';

class DeviceInfo {
  final DeviceType deviceType;
  final Orientation orientation;
  final double screenWidth;
  final double screenHeight;

  DeviceInfo({
    required this.deviceType,
    required this.orientation,
    required this.screenWidth,
    required this.screenHeight,
  });
}
