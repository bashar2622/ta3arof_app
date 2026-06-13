import 'package:ta3arof/core/utils/responsive/device_type.dart';

class Responsive {
  static DeviceType getDeviceType(double width) {
    // Orientation orientation = mediaQueryData.orientation;
    // double width = orientation == Orientation.landscape
    //     ? mediaQueryData
    //           .size
    //           .height // in landscape, use height
    //     : mediaQueryData.size.width; // in portrait, use width

    // Update the thresholds
    if (width >= 1024) {
      return DeviceType.desktop;
    } else if (width >= 600) {
      return DeviceType.tablet;
    } else {
      return DeviceType.mobile;
    }
  }
}
