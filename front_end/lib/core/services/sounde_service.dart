import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

class SoundService {
  // إنشاء نسخة واحدة فقط (Singleton)
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  final AudioPlayer _player = AudioPlayer();

  // دالة مخصصة للانفجار والاحتفال (Badge or Match)
  Future<void> playCelebration() async {
    await _player.play(AssetSource('sounds/achievement2.mp3'));
    HapticFeedback.heavyImpact(); // هزة قوية للاحتفال
  }

  // دالة مخصصة للفقاعة (Like or Message)
  Future<void> playBubble() async {
    await _player.play(AssetSource('sounds/bubble_pop.mp3'));
    HapticFeedback.lightImpact(); // هزة خفيفة وناعمة
  }

  // دالة للتنبيه عند الخطأ
  Future<void> playError() async {
    Vibration.vibrate(duration: 200); // يهتز لمدة نصف ثانية
  }
}
