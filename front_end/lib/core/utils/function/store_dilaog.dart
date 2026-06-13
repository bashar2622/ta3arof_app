import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/domain/entity/store_entity.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';

class StoreDilaog {
  static void showConfirmationDialog(
    BuildContext context,
    int id,
    String points,
    String prize,
    VoidCallback onReplace,
  ) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        // استخدمنا Dialog بدلاً من AlertDialog لتصميم مخصص
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // أيقونة جذابة بدلاً من مجرد نص
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.swap_horizontal_circle,
                  size: 50,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "تأكيد الاستبدال",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // نص منسق يسهل قراءته
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                    fontFamily: 'Cairo',
                  ), // تأكد من استخدام خطك
                  children: [
                    const TextSpan(text: "هل أنت متأكد من استبدال "),
                    TextSpan(
                      text: "$points نقطة",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const TextSpan(text: " مقابل "),
                    TextSpan(
                      text: "$prize 🪙",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "إلغاء",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        HapticFeedback.mediumImpact();
                        onReplace.call();
                      },
                      child: const Text(
                        "تأكيد",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void showPaymentMethods(BuildContext context, CoinPlan plan) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // يمنحك تحكماً أفضل في الطول
      backgroundColor: Colors.transparent, // لجعل الحواف تبدو دائرية حقاً
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle Bar (لإعطاء شكل مودرن)
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "طريقة الدفع",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'Cairo',
                ),
              ),
              const SizedBox(height: 20),

              /// ✅ Manual Payment
              _paymentTile(
                context: context,
                icon: Icons.account_balance_wallet_rounded,
                title: "تحويل مباشر (الهرم / الفؤاد)",
                subtitle: "الخيار الأسرع محلياً",
                color: Colors.green,
                onTap: () {
                  Navigator.pop(context);
                  showProfessionalPaymentDialog(context, plan);
                },
              ),

              const SizedBox(height: 12),

              /// 🚧 PayPal
              _paymentTile(
                context: context,
                icon: Icons.paypal_rounded,
                title: "PayPal",
                subtitle: "متوفر قريباً للمستخدمين دولياً",
                color: Colors.blue,
                disabled: true,
              ),

              const SizedBox(height: 12),

              /// 🚧 Credit Card
              _paymentTile(
                context: context,
                icon: Icons.credit_card_rounded,
                title: "البطاقة البنكية",
                subtitle: "Visa / MasterCard",
                color: Colors.orange,
                disabled: true,
              ),
              const SizedBox(height: 30), // مساحة أمان سفلية
            ],
          ),
        );
      },
    );
  }

  static Widget _paymentTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    VoidCallback? onTap,
    bool disabled = false,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: disabled ? 0.6 : 1.0,
      child: InkWell(
        onTap: disabled
            ? () => AppAlerts.showToast(
                context,
                "قريباً جداً في التحديث القادم! 🚀",
              )
            : onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: disabled
                  ? Colors.grey[200]!
                  : color.withValues(alpha: 0.3),
              width: 1.5,
            ),
            // إضافة ظل خفيف لإعطاء عمق (Depth)
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // أيقونة بخلفية ملونة خفيفة
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 15),
              // نصوص العرض
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: disabled ? Colors.grey : Colors.black87,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              // أيقونة الحالة
              if (disabled)
                const Icon(Icons.lock_outline, color: Colors.grey, size: 20)
              else
                Icon(Icons.arrow_forward_ios_rounded, color: color, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  static void showProfessionalPaymentDialog(
    BuildContext context,
    CoinPlan plan,
  ) {
    final ImagePicker picker = ImagePicker();

    String? imagePath;
    File? imageFile;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            Future<void> pickImage() async {
              final XFile? picked = await picker.pickImage(
                source: ImageSource.gallery,
                imageQuality: 70,
              );

              if (picked != null) {
                setState(() {
                  imagePath = picked.path;
                  imageFile = File(picked.path);
                });
              }
            }

            return Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: ColorsPalette.whaiteColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: ColorsPalette.primaryColor.withValues(alpha: 0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Material(
                  // لحماية الـ Widgets من الـ Style الخاص بالـ Dialog
                  color: Colors.transparent,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header مع أيقونة جذابة
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: ColorsPalette.accentColor.withValues(
                            alpha: 0.1,
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            color: ColorsPalette.accentColor,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "تأكيد طلب الشحن",
                          style: TextStyle(
                            color: ColorsPalette.primaryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "باقة: ${plan.coinsAmount} عملة - ${plan.price}\$",
                          style: TextStyle(
                            color: ColorsPalette.secondaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // منطقة عنوان المحفظة بتصميم احترافي
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: ColorsPalette.thirdColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      "عنوان USDT الخاص بنا:",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      "TX7h8s...j9s2",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.copy,
                                  size: 20,
                                  color: ColorsPalette.secondColor,
                                ),
                                onPressed: () {
                                  /* كود النسخ */
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // منطقة رفع الصورة (Dotted Border Look)
                        GestureDetector(
                          onTap: pickImage,
                          child: Container(
                            height: 120,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: ColorsPalette.secondColor.withValues(
                                alpha: 0.05,
                              ),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: ColorsPalette.secondColor.withValues(
                                  alpha: 0.3,
                                ),
                                style: BorderStyle
                                    .solid, // يمكنك استخدام package لعمل dashed
                              ),
                            ),
                            child: imageFile == null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(
                                        Icons.cloud_upload_outlined,
                                        size: 40,
                                      ),
                                      SizedBox(height: 8),
                                      Text("اضغط لرفع صورة الإيصال"),
                                    ],
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.file(
                                      imageFile!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 25),
                        Text(
                          "الدفع عبر الهرم / الفؤاد",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: ColorsPalette.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 15),

                        // عرض بيانات المستلم
                        _buildInfoRow("الاسم:", "بشار صافي"),
                        _buildInfoRow("المحافظة:", "حمص / سوريا"),
                        _buildInfoRow("الهاتف:", "0939469763"),

                        const Divider(height: 30),

                        const Text(
                          "بعد تحويل المبلغ، يرجى رفع صورة إيصال التحويل أدناه:",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12),
                        ),

                        const SizedBox(height: 15),

                        // أزرار التحكم
                        Row(
                          children: [
                            Expanded(
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "إلغاء",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  if (imagePath == null) {
                                    AppAlerts.showToast(
                                      context,
                                      "ارفع صورة الإيصال أولاً",
                                    );

                                    return;
                                  }

                                  /// 🔥 هنا أهم شيء
                                  context.read<StoreBloc>().add(
                                    PurchaseCoinsEvent(
                                      data: StoreEntity(
                                        imagePath!, // 👈 هذا اللي بدك
                                        planId: plan.id,
                                        method: 'manual',
                                      ),
                                    ),
                                  );

                                  Navigator.pop(context);
                                }, // _submit
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ColorsPalette.primaryColor,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "إرسال الآن",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

Widget _buildInfoRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Row(
          children: [
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(
                Icons.copy,
                size: 16,
                color: ColorsPalette.secondColor,
              ),
              onPressed: () {
                // كود نسخ النص للـ Clipboard
              },
            ),
          ],
        ),
      ],
    ),
  );
}
