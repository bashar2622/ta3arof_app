import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Request permissions for gallery + camera
  static Future<bool> requestMediaPermissions(BuildContext context) async {
    final cameraStatus = await Permission.camera.status;
    final photosStatus = await Permission.photos.status;
    // For Android 13+
    final storageStatus = await Permission.storage.status;

    // Case 1: Already granted
    if (_isGranted(cameraStatus) && _isGranted(photosStatus, storageStatus)) {
      return true;
    }

    // Case 2: Ask for permissions
    final Map<Permission, PermissionStatus> result = await [
      Permission.camera,
      Permission.photos,
      Permission.storage, // for android
    ].request();

    final cameraGranted = _isGranted(result[Permission.camera]);
    final photosGranted = _isGranted(
      result[Permission.photos],
      result[Permission.storage],
    );

    if (cameraGranted && photosGranted) {
      return true;
    }

    if (_isPermanentlyDenied(cameraStatus) ||
        _isPermanentlyDenied(photosStatus, storageStatus)) {
      // ignore: use_build_context_synchronously
      _showPermissionDialog(context);
    }

    return false;
  }

  static bool _isGranted(
    PermissionStatus? status, [
    PermissionStatus? androidStorage,
  ]) {
    return (status?.isGranted == true) || (androidStorage?.isGranted == true);
  }

  static bool _isPermanentlyDenied(
    PermissionStatus? status, [
    PermissionStatus? androidStorage,
  ]) {
    return (status?.isPermanentlyDenied == true) ||
        (androidStorage?.isPermanentlyDenied == true);
  }

  static void _showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Permissions Required"),
        content: const Text(
          "The app needs access to the camera and gallery to select images.\n\n"
          "Please enable permissions from Settings.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.of(context).pop();
            },
            child: const Text("Open Settings"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }
}
