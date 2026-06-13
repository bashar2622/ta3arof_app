import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class AuthNotifier extends ChangeNotifier {
  late final StreamSubscription streamSubscription;
  AuthNotifier(Stream stream) {
    streamSubscription = stream.listen((event) {
      Logger().i('Auth State changed: $event');
      notifyListeners();
    });
  }
  @override
  void dispose() {
    streamSubscription.cancel();
    super.dispose();
  }
}
