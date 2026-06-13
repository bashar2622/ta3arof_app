import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("المساعدة والدعم"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "كيف يمكننا مساعدتك؟",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // قسم الأسئلة الشائعة
            _buildSupportSection(
              title: "الأسئلة الشائعة",
              items: [
                _buildSupportTile(
                  Icons.help_outline,
                  "كيفية توثيق الحساب",
                  () {},
                ),
                _buildSupportTile(
                  Icons.lock_outline,
                  "مشاكل في تسجيل الدخول",
                  () {},
                ),
                _buildSupportTile(
                  Icons.payment,
                  "استفسارات حول اشتراك VIP",
                  () {},
                ),
              ],
            ),

            const SizedBox(height: 24),

            // قسم التواصل المباشر
            _buildSupportSection(
              title: "تواصل معنا",
              items: [
                _buildSupportTile(
                  Icons.email_outlined,
                  "إرسال بريد إلكتروني",
                  () {
                    // فتح تطبيق الإيميل
                  },
                ),
                _buildSupportTile(
                  Icons.chat_bubble_outline,
                  "تحدث مع الدعم الفني",
                  () {
                    // فتح شات مباشر أو واتساب
                  },
                ),
              ],
            ),

            const SizedBox(height: 40),

            // نسخة التطبيق
            const Center(
              child: Text(
                "إصدار التطبيق 1.0.0",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportSection({
    required String title,
    required List<Widget> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildSupportTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: onTap,
    );
  }
}
