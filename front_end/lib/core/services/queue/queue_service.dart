import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/task_model.dart';

class SyncService {
  final Dio dio;
  static final SyncService _instance = SyncService._internal(dio: sl<Dio>());
  factory SyncService() => _instance;
  SyncService._internal({required this.dio}) {
    Connectivity().onConnectivityChanged.listen((event) {
      if (!event.contains(ConnectivityResult.none)) {
        syncData();
      }
    });
  }

  //final Dio _dio = Dio(BaseOptions(baseUrl: EndPoint.baseUrl));
  bool _isSyncing = false;
  final _syncStatusController =
      StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get syncStatusStream =>
      _syncStatusController.stream;
  // إضافة طلب جديد للـ Queue
  Future<void> addTask(
    String taskId,
    String endpoint,
    String method,
    Map<String, dynamic> data,
  ) async {
    var box = Hive.box('sync_queue');
    await box.put(taskId, {
      'id': taskId,
      'endpoint': endpoint,
      'method': method,
      'data': data,
    });
    syncData();
  }

  // عملية المزامنة
  Future<void> syncData() async {
    if (_isSyncing) return;
    var connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult == ConnectivityResult.none) return;

    var box = Hive.box('sync_queue');

    if (box.isEmpty) return;

    _isSyncing = true;

    List<dynamic> keys = box.keys.toList();
    for (var key in keys) {
      final rawData = box.get(key);
      if (rawData == null) continue;
      final task = SyncTask.fromMap(rawData);

      try {
        final response = await dio.request(
          task.endpoint,
          data: task.data,
          options: Options(method: task.method),
        );
        _syncStatusController.add({
          'taskId': task.id,
          'status': 'success',
          'message': response.data['message'] ?? 'تمت العملية بنجاح',
        });
        Logger().i(response);
        await box.delete(key);
      } catch (e) {
        String errorMessage = "حدث خطأ غير متوقع";
        if (e is DioException) {
          errorMessage =
              e.response?.data['message'] ?? "خطأ في الاتصال بالسيرفر";
          // إذا السيرفر رد بـ 500، غالباً المشكلة من عنده، فمنوقف المزامنة مؤقتاً (break)
          _syncStatusController.add({
            'taskId': task.id,
            'status': 'error',
            'message': errorMessage,
          });
          if (e.response?.statusCode == 500) {
            _isSyncing = false;
            break;
          }

          // إذا الخطأ 404 أو 400، هي المهمة "مستحيل تنجح"، فاحذفها فوراً كرمال ينقص الرقم
          if (e.response?.statusCode == 400 || e.response?.statusCode == 404) {
            await box.delete(key);
          }
        }

        _isSyncing = false;
        break;
      }
    }
    _isSyncing = false;
  }
}
