import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart'
    as live; // استخدمنا alias للتفريق
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/features/add_freind/presentation/bloc/usersearch_bloc.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  // 1. إعداد الكونتورلرز واللوجر
  final live.MobileScannerController cameraController =
      live.MobileScannerController();
  final ImagePicker _picker = ImagePicker();
  final Logger logger = Logger();

  // 2. إعداد محرك البحث اليدوي (ML Kit) حسب التوثيق
  final BarcodeScanner _manualScanner = BarcodeScanner(
    formats: [BarcodeFormat.qrCode],
  );

  File? _selectedImage;
  bool _isProcessing = false;
  @override
  Widget build(BuildContext context) {
    return BlocListener<UserSearchBloc, UserSearchState>(
      listener: (context, state) {
        if (state is UserFound) {
          // عند النجاح: نوقف الأنيميشن وننتقل
          setState(() => _isProcessing = false);
          logger.i("تم العثور على المستخدم: ${state.user}");
          context.push(AppScreensKeys.userProfileView);
        } else if (state is UserNotFound) {
          _showErrorAndReset("المستخدم غير موجود");
        } else if (state is SearchError) {
          _showErrorAndReset(state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("امسح الرمز"),
          actions: [
            IconButton(
              icon: const Icon(Icons.image_search, size: 28),
              onPressed: _isProcessing ? null : _scanImageFromGallery,
            ),
          ],
        ),
        body: Stack(
          alignment: Alignment.center,
          children: [
            // 1. الكاميرا الحية
            live.MobileScanner(
              controller: cameraController,
              onDetect: (capture) {
                final List<live.Barcode> barcodes = capture.barcodes;
                if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
                  final String code = barcodes.first.rawValue!;
                  // تشغيل البحث عبر الـ Bloc
                  context.read<UserSearchBloc>().add(ExecuteSearch(code));
                }
              },
            ),

            // 2. تعتيم الخلفية
            if (_selectedImage != null ||
                context.watch<UserSearchBloc>().state is UserSearchLoading)
              Container(color: Colors.black.withValues(alpha: 0.7)),

            // 3. المربع (Overlay) والمعاينة
            Center(
              child: BlocBuilder<UserSearchBloc, UserSearchState>(
                builder: (context, state) {
                  // حالة التحميل سواء من المعرض أو الكاميرا
                  final bool isLoading =
                      _isProcessing || state is UserSearchLoading;

                  return Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isLoading ? Colors.blueAccent : Colors.white,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // عرض الصورة إذا تم اختيارها من المعرض
                        if (_selectedImage != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.file(
                              _selectedImage!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),

                        // تأثير الليزر المتحرك (يعمل في حالتين: صورة المعرض أو تحميل الـ Bloc)
                        if (isLoading) const ScanningLineAnimated(width: 260),

                        // تعتيم بسيط أثناء المعالجة
                        if (isLoading) Container(color: Colors.black26),

                        // زر الإغلاق (يظهر فقط عند اختيار صورة من المعرض)
                        if (_selectedImage != null && !isLoading)
                          Positioned(
                            top: 10,
                            right: 10,
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedImage = null),
                              child: const CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.black54,
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // تعديل دالة المعرض لتعمل مع الـ Bloc
  Future<void> _scanImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() {
      _selectedImage = File(image.path);
      _isProcessing = true;
    });

    try {
      final inputImage = InputImage.fromFilePath(image.path);
      final List<Barcode> barcodes = await _manualScanner.processImage(
        inputImage,
      );

      if (barcodes.isEmpty) {
        _showErrorAndReset("هذه الصورة لا تحتوي على رمز QR");
        return;
      }

      final String? rawValue = barcodes.first.rawValue;
      if (rawValue != null) {
        // بدلاً من التنقل اليدوي، نرسل الكود للـ Bloc ليكمل المهمة (التأخير + طلب السيرفر)
        if (!mounted) return;
        context.read<UserSearchBloc>().add(ExecuteSearch(rawValue));
      }
    } catch (e) {
      _showErrorAndReset("حدث خطأ أثناء معالجة الصورة");
    }
  }

  void _checkUserAndNavigate(String identifier) async {
    // إيقاف الكاميرا فوراً لمنع التكرار
    await cameraController.stop();
    logger.i("جاري التحقق من المعرف في قاعدة البيانات: $identifier");

    // هنا تضع كود الـ API الخاص بـ Laravel
    // مثال:
    if (identifier.isNotEmpty) {
      // إذا نجح التحقق، نغلق الكاميرا ونعود للبروفايل
      if (!mounted) return;
      Navigator.pop(context, identifier);
    } else {
      _showErrorAndReset("المستخدم غير موجود");
      await cameraController.start();
    }
  }

  void _showErrorAndReset(String message) {
    setState(() {
      _selectedImage = null;
      _isProcessing = false;
    });
    AppAlerts.showToast(context, message);
  }

  Widget _buildScannerOverlay() {
    return Center(
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  @override
  void dispose() {
    logger.d("تنظيف الموارد وإغلاق الكاميرا والماسح اليدوي");
    cameraController.dispose();
    _manualScanner.close(); // إغلاق محرك ML Kit
    super.dispose();
  }
}

class ScanningLineAnimated extends StatefulWidget {
  final double width;
  const ScanningLineAnimated({super.key, required this.width});

  @override
  State<ScanningLineAnimated> createState() => _ScanningLineAnimatedState();
}

class _ScanningLineAnimatedState extends State<ScanningLineAnimated>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true); // الحركة صعوداً ونزولاً باستمرار
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: _controller.value * widget.width, // يتحرك بناءً على العرض
          child: Container(
            width: widget.width,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blueAccent.withValues(alpha: 0.0),
                  Colors.blueAccent, // لون الليزر
                  Colors.blueAccent.withValues(alpha: 0.0),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withValues(alpha: 0.5),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
