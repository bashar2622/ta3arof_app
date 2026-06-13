import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/features/add_freind/presentation/bloc/usersearch_bloc.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

import 'package:ta3arof/features/add_freind/presentation/screen/qr_scanner.dart';

class AddFriendScreen extends StatefulWidget {
  const AddFriendScreen({super.key});

  @override
  State<AddFriendScreen> createState() => _AddFriendScreenState();
}

class _AddFriendScreenState extends State<AddFriendScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UserSearchBloc>(),
      child: AddFriendBody(),
    );
  }
}

class AddFriendBody extends StatefulWidget {
  const AddFriendBody({super.key});

  @override
  State<AddFriendBody> createState() => _AddFriendBodyState();
}

class _AddFriendBodyState extends State<AddFriendBody> {
  final ScreenshotController screenshotController = ScreenshotController();
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "إضافة",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. حقل البحث
            _buildSearchField(),
            const SizedBox(height: 20),

            // 2. خيارات الإنشاء والنسخ
            _buildActionList(),
            const SizedBox(height: 25),

            // 3. بطاقة الـ QR (الجزء الذي سيتم تصويره)
            Screenshot(
              controller: screenshotController,
              child: _buildProfileCard(),
            ),
            const SizedBox(height: 30),

            // 4. أزرار التحكم السفلية
            _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  // ويدجت البحث
  Widget _buildSearchField() {
    return BlocListener<UserSearchBloc, UserSearchState>(
      listener: (context, state) {
        if (state is UserFound) {
          FocusScope.of(context).unfocus();
          context.push(AppScreensKeys.userProfileView);
          Logger().i("تم العثور على المستخدم: ${state.user.profile!.name}");
        } else if (state is UserNotFound) {
          AppAlerts.showMyToast(context, state.message, true);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(25),
        ),
        child: TextField(
          controller: _searchController,
          textAlign: TextAlign.right,
          textInputAction:
              TextInputAction.search, // تغيير زر الإدخال إلى أيقونة بحث
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              // استدعاء الـ Bloc لبدء البحث عند ضغط "Enter" أو "Search"
              context.read<UserSearchBloc>().add(ExecuteSearch(value.trim()));
            }
          },
          decoration: InputDecoration(
            hintText: "البحث عن معرّف Ta3arof",
            prefixIcon: BlocBuilder<UserSearchBloc, UserSearchState>(
              builder: (context, state) {
                // إذا كان البحث جارياً، نغير الأيقونة لمؤشر تحميل صغير
                if (state is UserSearchLoading) {
                  return const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.grey,
                      ),
                    ),
                  );
                }
                return const Icon(Icons.search, color: Colors.grey);
              },
            ),
            suffixIcon: IconButton(
              icon: const Icon(Icons.close, color: Colors.grey, size: 20),
              onPressed: () {
                _searchController.clear();
              },
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }

  // قائمة الخيارات العلوية
  Widget _buildActionList() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          // _buildListTile(Icons.group_add_outlined, "إنشاء مجموعة دردشة"),
          // const Divider(height: 1, indent: 50),
          _buildListTile(
            Icons.qr_code_scanner,
            "انسخ رمز الاستجابة السريع",
            () {
              context.push(
                AppScreensKeys.qRScannerScreen,
                extra: {'bloc': context.read<UserSearchBloc>()},
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: const Icon(Icons.arrow_back_ios, size: 16, color: Colors.grey),
      title: Text(title, textAlign: TextAlign.right),
      trailing: Icon(icon, color: Colors.black),
      onTap: () => onTap(),
    );
  }

  // بطاقة البروفايل والـ QR
  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "Bashar Safi",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "@lol_basharsafi",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(width: 15),
              const CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(
                  "https://via.placeholder.com/150",
                ), // ضع صورتك هنا
              ),
            ],
          ),
          const SizedBox(height: 30),
          // توليد الـ QR Code
          QrImageView(
            data: "user_id_12345", // البيانات التي يحملها الكود
            version: QrVersions.auto,
            size: 200.0,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // أزرار الحفظ والمشاركة
  Widget _buildBottomButtons() {
    return Column(
      children: [
        _buildCustomButton(
          label: "حفظ كصورة",
          icon: Icons.download,
          backgroundColor: const Color(0xFFF1F1F1),
          textColor: Colors.black,
          onTap: () async {
            final image = await screenshotController.capture();
            // كود الحفظ في الاستديو
          },
        ),
        const SizedBox(height: 12),
        _buildCustomButton(
          label: "مشاركة الرمز",
          icon: Icons.share,
          backgroundColor: const Color(0xFF7B61FF),
          textColor: Colors.white,
          onTap: () async {
            final image = await screenshotController.capture();
            if (image != null) {
              // استدعاء دالة المشاركة التي شرحناها سابقاً
            }
          },
        ),
      ],
    );
  }

  Widget _buildCustomButton({
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        onPressed: onTap,
        icon: Icon(icon, color: textColor, size: 20),
        label: Text(label, style: TextStyle(color: textColor, fontSize: 16)),
      ),
    );
  }
}
