import 'package:ta3arof/core/constantse/api_end_points.dart';

class RequestModel {
  final int id;
  final String status;
  final DateTime createdAt;
  final reciverModel reciever;
  final SenderModel? sender;

  RequestModel({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.reciever,
    this.sender,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      id: json['id'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      reciever: reciverModel.fromJson(json['reciever']),
      sender: json['sender'] != null
          ? SenderModel.fromJson(json['sender'])
          : null,
    );
  }
}

class reciverModel {
  final int id;

  reciverModel({required this.id});

  factory reciverModel.fromJson(Map<String, dynamic> json) {
    return reciverModel(id: json['id']);
  }
}

class SenderModel {
  final int id;
  final String? name;
  final String? avatar;

  SenderModel({required this.id, this.name, this.avatar});

  factory SenderModel.fromJson(Map<String, dynamic> json) {
    return SenderModel(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
    );
  }

  /// useful helper for full image url
  String? get fullAvatarUrl {
    if (avatar == null) return null;
    return "${EndPoint.images} $avatar";
  }
}
