class SyncTask {
  final String id;
  final String endpoint; // مثلاً /badges/mark-celebrated
  final Map<String, dynamic> data;
  final String method; // POST, PUT

  SyncTask({
    required this.id,
    required this.endpoint,
    required this.data,
    required this.method,
  });
  factory SyncTask.fromMap(Map<dynamic, dynamic> map) {
    return SyncTask(
      id: map['id'].toString(),
      endpoint: map['endpoint'].toString(),
      method: map['method'].toString(),
      data: Map<String, dynamic>.from(map['data'] ?? {}),
    );
  }
}
