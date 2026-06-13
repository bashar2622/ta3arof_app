import 'package:flutter/cupertino.dart';

class GlobalContext {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  BuildContext? get currentContext => navigatorKey.currentContext;
}
