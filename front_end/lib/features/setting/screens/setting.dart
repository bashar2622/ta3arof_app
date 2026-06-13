import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/socket_service.dart';
import 'package:ta3arof/core/utils/logout_reason.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/shared/widgets/custom_dilaog.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  late double screenWidth;
  late double screenHeight;

  // قيم الخصوصية والتنبيهات
  bool profileDiscovery = true;
  bool showDistance = true;
  bool pushNotifications = true;
  bool emailNotifications = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.of(context).size;
    screenWidth = size.width;
    screenHeight = size.height;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        // أضفنا سكرول لتسع الخيارات الجديدة
        child: Column(
          children: [
            // Header (الذي صممته أنت)
            _buildHeader(theme),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- قسم الخصوصية (Privacy) ---
                  _sectionTitle("الخصوصية والأمان"),
                  _buildSwitchTile(
                    Icons.visibility,
                    "ظهور الملف الشخصي",
                    "السماح للآخرين بإيجادك في البحث",
                    profileDiscovery,
                    (val) => setState(() => profileDiscovery = val),
                  ),
                  _buildSwitchTile(
                    Icons.location_on,
                    "إظهار المسافة",
                    "عرض بعدك عن المستخدمين الآخرين",
                    showDistance,
                    (val) => setState(() => showDistance = val),
                  ),
                  _buildActionTile(Icons.block, "المستخدمين المحظورين", () {
                    // الانتقال لشاشة المحظورين التي سننشئها
                    context.push(AppScreensKeys.blockedUser);
                  }),

                  const Divider(),

                  // --- قسم التنبيهات (Notifications) ---
                  _sectionTitle("الإشعارات"),
                  _buildSwitchTile(
                    Icons.notifications_active,
                    "إشعارات التطبيق",
                    "تلقي تنبيهات عند حدوث تفاعل",
                    pushNotifications,
                    (val) => setState(() => pushNotifications = val),
                  ),

                  const Divider(),

                  // --- قسم الحساب والدعم (Account & Support) ---
                  _sectionTitle("أخرى"),
                  _buildActionTile(Icons.language, "اللغة", () {
                    // تغيير اللغة
                  }),
                  _buildActionTile(Icons.help_outline, "مركز المساعدة", () {}),
                  _buildActionTile(Icons.info_outline, "عن تعارف", () {}),

                  const SizedBox(height: 30),

                  // --- أزرار الخروج والحذف ---
                  _buildLogoutButton(),
                  _buildDeleteAccountButton(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widgets مساعدة لبناء الواجهة بشكل أنظف ---

  Widget _buildHeader(ThemeData theme) {
    return Container(
      height: screenHeight * 0.18,
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => context.pop(),
          ),
          const Spacer(),
          Text(
            "الإعدادات",
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    IconData icon,
    String title,
    String subTitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(subTitle, style: const TextStyle(fontSize: 12)),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  Widget _buildActionTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          // منطق تسجيل الخروج
          showCustomDialog(
            context: context,
            title: 'تنبيه ',
            icon: Icons.security_rounded,
            message: 'هل انت متأكد من تسجيل الخروج من الحساب ؟',
            buttonText: 'تسجيل الخروج',
            onPressed: () async {
              sl<LaravelEchoService>().disconnect();
              context.read<AuthBloc>().add(
                AuthEvent.logOut(reason: AuthLogoutReason.manual),
              );
            },
          );
        },
        icon: const Icon(Icons.logout),
        label: const Text("تسجيل الخروج"),
        style: OutlinedButton.styleFrom(foregroundColor: Colors.blue),
      ),
    );
  }

  Widget _buildDeleteAccountButton() {
    return Center(
      child: TextButton(
        onPressed: () {
          // منطق حذف الحساب
        },
        child: const Text(
          "حذف الحساب نهائياً",
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
