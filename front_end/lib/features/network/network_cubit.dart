import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:logger/logger.dart';

enum ConnectivityStatus { initial, connected, disconnected }

class NetworkCubit extends Cubit<ConnectivityStatus> {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription? _subscription;

  NetworkCubit() : super(ConnectivityStatus.connected) {
    _monitorConnection();
  }
  void _monitorConnection() {
    // فحص الحالة فوراً عند بدء التطبيق
    _connectivity.checkConnectivity().then((results) => _checkStatus(results));

    // الاستماع للتغيرات
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _checkStatus(results);
    });
  }

  Future<void> _checkStatus(List<ConnectivityResult> results) async {
    Logger().i(results[0]);
    bool isConnected = results.any(
      (element) =>
          element == ConnectivityResult.mobile ||
          element == ConnectivityResult.wifi ||
          element == ConnectivityResult.ethernet,
    );

    if (!isConnected) {
      _updateState(ConnectivityStatus.disconnected);
      return;
    }

    // الآن نتأكد من وجود إنترنت فعلي
    bool hasInternet = await InternetConnectionChecker.instance.hasConnection;

    _updateState(
      hasInternet
          ? ConnectivityStatus.connected
          : ConnectivityStatus.disconnected,
    );
  }

  void _updateState(ConnectivityStatus newStatus) {
    // أهم سطر للأداء: لا ترسل الحالة إذا لم تتغير
    if (state != newStatus) {
      emit(newStatus);
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel(); // حماية من تسريب الذاكرة
    return super.close();
  }
}
