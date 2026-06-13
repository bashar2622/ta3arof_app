import 'package:flutter/material.dart';

class BadgeEntity {
  final String name;
  final IconData icon;
  final Color color;

  BadgeEntity({required this.name, required this.icon, required this.color});
}

class BadgeService {
  static BadgeEntity getBadgeDetails(String badgeKey) {
    switch (badgeKey) {
      // 1. الشارات الأمنية والرسمية
      case 'identity_verified':
        return BadgeEntity(
          name: "موثق الهوية",
          icon: Icons.verified_user,
          color: Colors.blue,
        );
      case 'phone_verified':
        return BadgeEntity(
          name: "هاتف مؤكد",
          icon: Icons.phonelink_ring,
          color: Colors.green,
        );
      case 'top_user':
        return BadgeEntity(
          name: "مستخدم مثالي",
          icon: Icons.workspace_premium,
          color: Colors.orange,
        );

      // 2. شارات التفاعل والنشاط
      case 'fast_responder':
        return BadgeEntity(
          name: "رد سريع",
          icon: Icons.bolt,
          color: Colors.amber,
        );
      case 'highly_liked':
        return BadgeEntity(
          name: "شعلة نشاط",
          icon: Icons.local_fire_department,
          color: Colors.red,
        );
      case 'night_owl':
        return BadgeEntity(
          name: "كائن ليلي",
          icon: Icons.dark_mode,
          color: Colors.indigo,
        );
      case 'early_bird':
        return BadgeEntity(
          name: "صباحي",
          icon: Icons.dark_mode,
          color: Colors.indigo,
        );
      // 3. شارات العضوية والتميز
      case 'golden_member':
        return BadgeEntity(
          name: "عضو ذهبي",
          icon: Icons.military_tech,
          color: Colors.amber.shade700,
        );
      case 'pioneer_member':
        return BadgeEntity(
          name: "عضو ماسي",
          icon: Icons.diamond,
          color: Colors.cyan,
        );
      case 'supporter':
        return BadgeEntity(
          name: "داعم",
          icon: Icons.diamond,
          color: Colors.cyan,
        );
      // 4. شارات الحالة الاجتماعية والجدية
      case 'serious_seeker':
        return BadgeEntity(
          name: "باحث جاد",
          icon: Icons.gavel,
          color: Colors.brown,
        );
      case 'social_star':
        return BadgeEntity(
          name: "نجم اجتماعي",
          icon: Icons.star,
          color: Colors.purple,
        );

      default:
        return BadgeEntity(
          name: "شارة",
          icon: Icons.help_outline,
          color: Colors.grey,
        );
    }
  }
}

class BadgeModel {
  final int id;
  final String name;

  BadgeModel({required this.id, required this.name});

  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
  factory BadgeModel.empty() {
    return BadgeModel(id: 0, name: '');
  }
}
