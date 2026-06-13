import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/features/ai_assestant/data_source/locale/bot_data.dart';

class AiAssestant extends StatefulWidget {
  const AiAssestant({super.key});

  @override
  State<AiAssestant> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<AiAssestant> {
  final List<Map<String, String>> _messages = [
    {
      "sender": "bot",
      "text":
          "أهلاً بك في مساعدك الشخصي! 🌟\nكيف يمكنني مساعدتك اليوم في رحلتك داخل التطبيق؟",
    },
  ];

  final ScrollController _scrollController = ScrollController();

  void _showPointsPopup() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // عشان نساوي حواف مدورة
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: ColorsPalette.whaiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // خط صغير فوق للجمالية
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: ColorsPalette.dividerColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Icon(
              Icons.monetization_on,
              size: 60,
              color: ColorsPalette.accentColor,
            ),
            const SizedBox(height: 10),
            const Text(
              "نظام النقاط الذكي",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: ColorsPalette.primaryColor,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "اجمع النقاط مجاناً واستخدمها لرفع ترتيب بروفايلك أو إرسال هدايا مميزة!",
              textAlign: TextAlign.center,
              style: TextStyle(color: ColorsPalette.secondaryTextColor),
            ),
            const SizedBox(height: 20),
            // عرض المهام بشكل مرتب
            _buildPointItem(Icons.login, "تسجيل دخول يومي", "+10 نقاط"),
            _buildPointItem(Icons.verified_user, "توثيق الحساب", "+500 نقطة"),
            _buildPointItem(Icons.star, "الحصول على شارة", "+200 نقطة"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsPalette.primaryColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "فهمت ذلك",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleUserAction(String title, String key) {
    if (key == 'points') {
      _showPointsPopup(); // دالة مخصصة للنقاط
      return;
    }

    // المنطق القديم لباقي الأزرار
    setState(() {
      _messages.add({"sender": "user", "text": title});
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() {
        _messages.add({"sender": "bot", "text": botData[key]!});
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsPalette.backgroundColor,
      appBar: AppBar(
        title: const Text(
          "المساعد الذكي",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: ColorsPalette.primaryColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildChatBubble(msg["text"]!, msg["sender"] == "user");
              },
            ),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? ColorsPalette.secondColor : ColorsPalette.whaiteColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: isUser ? const Radius.circular(18) : Radius.zero,
            bottomRight: isUser ? Radius.zero : const Radius.circular(18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : ColorsPalette.primaryTextColor,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: const BoxDecoration(
        color: ColorsPalette.whaiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: SingleChildScrollView(
        // الحل السحري عشان ما تعجق الشاشة
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            _actionChip("ℹ️ الميزات", "info"),
            const SizedBox(width: 8),
            _actionChip("🏅 الشارات", "badges"), // الميزة الجديدة
            const SizedBox(width: 8),
            _actionChip("💡 نصائح", "tips"),
            const SizedBox(width: 8),
            _actionChip("🛡️ الأمان", "safety", isWarning: true),
            const SizedBox(width: 8),
            _actionChip("✅ التوثيق", "verify"),
            const SizedBox(width: 8),
            _actionChip("🔍 المطابقات", "matches"),
            const SizedBox(width: 8),
            _actionChip("⚠️ الحذف", "delete", isDanger: true),
            const SizedBox(width: 8),
            _actionChip("💰 نظام النقاط", "points"),
            // هون فيك تضيف قد ما بدك ميزات مستقبلاً.. بس ضيف SizedBox و Chip
          ],
        ),
      ),
    );
  }

  Widget _actionChip(
    String label,
    String key, {
    bool isWarning = false,
    bool isDanger = false,
  }) {
    Color bgColor = ColorsPalette.thirdColor;
    Color textColor = ColorsPalette.primaryColor;

    if (isWarning) bgColor = ColorsPalette.warningColor.withValues(alpha: 0.2);
    if (isDanger) bgColor = ColorsPalette.dangerColor.withValues(alpha: 0.15);
    if (isDanger) textColor = ColorsPalette.dangerColor;

    return ActionChip(
      label: Text(label),
      onPressed: () => _handleUserAction(label, key),
      backgroundColor: bgColor,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      labelStyle: TextStyle(
        fontSize: 13,
        color: textColor,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

// ويدجت صغيرة لبناء أسطر المهام
Widget _buildPointItem(IconData icon, String title, String points) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Icon(icon, color: ColorsPalette.secondColor, size: 24),
        const SizedBox(width: 15),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        const Spacer(),
        Text(
          points,
          style: const TextStyle(
            color: ColorsPalette.successColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
