import 'dart:convert';

class OfferResponse {
  final List<Offer> offers;
  final String serverTime;

  OfferResponse({required this.offers, required this.serverTime});

  factory OfferResponse.fromJson(Map<String, dynamic> json) {
    return OfferResponse(
      offers: List<Offer>.from(json['offers'].map((x) => Offer.fromJson(x))),
      serverTime: json['server_time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'offers': List<dynamic>.from(offers.map((x) => x.toJson())),
      'server_time': serverTime,
    };
  }
}

// Offer model
class Offer {
  final int id;
  final String title;
  final String subtitle;
  final String image;
  final String type;
  final int value;
  final double price;
  final int maxClaims;
  final DateTime startAt;
  final DateTime endAt;
  final bool availableVideo;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Offer({
    required this.id,
    required this.availableVideo,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.type,
    required this.value,
    required this.price,
    required this.maxClaims,
    required this.startAt,
    required this.endAt,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      availableVideo: json['available_video'] ?? false,
      title: json['title'],
      subtitle: json['subtitle'],
      image: json['image'],
      type: json['type'],
      value: json['value'],
      price: json['price'].toDouble(),
      maxClaims: json['max_claims'],
      startAt: DateTime.parse(json['start_at']),
      endAt: DateTime.parse(json['end_at']),
      isActive: json['is_active'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'image': image,
      'type': type,
      'value': value,
      'price': price,
      'max_claims': maxClaims,
      'start_at': startAt.toIso8601String(),
      'end_at': endAt.toIso8601String(),
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
