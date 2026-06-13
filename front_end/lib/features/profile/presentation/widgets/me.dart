import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/web.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/device_services.dart';
import 'package:ta3arof/core/utils/function/share_profile.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/features/profile/presentation/widgets/avatart.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:ta3arof/shared/widgets/vip_remining.dart';

class Me extends StatelessWidget {
  final double screenWidth;
  final ThemeData theme;
  final UserAllDetailsModel data;

  const Me({
    super.key,
    required this.screenWidth,
    required this.theme,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = theme.colorScheme;

    return BlocConsumer<UserstateBloc, UserState>(
      listener: (context, state) {
        Logger().i('user state freature cahnges...............');
      },
      builder: (context, state) {
        final profileData = state;
        final profile = data.profile;
        Logger().i(profileData.points);
        final bool isVip = state.isVip;
        final bool isBoosted = profileData.isBoosted;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (state.isVip)
                    VipCountdownWidget(
                      vipUntil: state.vipUntil,
                      serverTime: state.serverTime,
                    ),
                  Spacer(),
                  GestureDetector(
                    onTap: () => ShareProfile.onSharePressed(context, data),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Icon(
                        FontAwesomeIcons.shareNodes,
                        color: Colors.black,
                        size: 26,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  BoostedAvatar(
                    isBoosted: isBoosted,
                    imageUrl: EndPoint.images + profileData.avatar,
                    theme: theme,
                  ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     // 1. الإطار الخارجي المتوهج للـ Boost
                  //     boxShadow: [
                  //       if (isBoosted)
                  //         BoxShadow(
                  //           color: Colors.purpleAccent.withValues(
                  //             alpha: 0.6,
                  //           ), // لون مميز للـ Boost مثل البنفسجي أو البرق
                  //           blurRadius: 2,
                  //           spreadRadius: 2,
                  //         ),
                  //       if (!isBoosted)
                  //         BoxShadow(
                  //           color: Colors.black12,
                  //           blurRadius: 8,
                  //           spreadRadius: 2,
                  //         ),
                  //     ],
                  //   ),
                  //   child: Stack(
                  //     // استخدم Stack لإضافة أيقونة البرق إذا كان Boosted
                  //     alignment: Alignment.bottomRight,
                  //     children: [
                  //       Container(
                  //         decoration: BoxDecoration(
                  //           shape: BoxShape.circle,
                  //           border: Border.all(
                  //             width: 2,
                  //             // 2. لون الإطار: ذهبي للـ VIP، أو لون متوهج للـ Boost
                  //             color: isBoosted
                  //                 ? ColorsPalette.boostedColor
                  //                 : (isVip
                  //                       ? ColorsPalette.accentColor
                  //                       : ColorsPalette.backgroundColor),
                  //           ),
                  //         ),
                  //         child: CircleAvatar(
                  //           radius: 40,
                  //           backgroundImage: NetworkImage(
                  //             EndPoint.images + profileData.avatar,
                  //           ),
                  //         ),
                  //       ),
                  //       // 3. علامة البرق الصغيرة في زاوية الصورة للـ Boost
                  //       if (isBoosted)
                  //         Positioned(
                  //           right: 0,
                  //           bottom: 0,
                  //           child: Container(
                  //             padding: EdgeInsets.all(2),
                  //             decoration: BoxDecoration(
                  //               color: Colors.white,
                  //               shape: BoxShape.circle,
                  //             ),
                  //             child: Icon(
                  //               FontAwesomeIcons.bolt,
                  //               size: 14,
                  //               color: ColorsPalette.boostedColor,
                  //             ),
                  //           ),
                  //         ),
                  //     ],
                  //   ),
                  // ),
                  const SizedBox(width: 15),

                  // التفاصيل النصية
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // السطر الأول: الاسم والـ VIP
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            Text(
                              profileData.name,
                              style: theme.textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                // 4. تغيير لون الاسم إذا كان VIP فقط
                                color: isVip ? ColorsPalette.vip : null,
                              ),
                            ),

                            _buildVipBadge(theme, colorScheme),
                          ],
                        ),

                        const SizedBox(height: 4),

                        // السطر الثاني: الـ ID مع أيقونة النسخ
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                profile!.identifier,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: ColorsPalette.secondaryTextColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => DeviceServices.copyToClipboard(
                                context,
                                profile.identifier,
                              ),
                              child: const Icon(
                                FontAwesomeIcons.copy,
                                size: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // السطر الثالث: العملات والنقاط (الإضافة الجديدة)
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            _buildBalanceItem(
                              icon: FontAwesomeIcons.coins,
                              color: Colors.amber,
                              value: profileData.coins.toString(),
                              label: "عملة",
                            ),
                            _buildBalanceItem(
                              icon: FontAwesomeIcons.gem,
                              color: Colors.blueAccent,
                              value: profileData.points.toString(),
                              label: "نقطة",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios_sharp,
                    size: 20,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            // زر التعديل بشكل عرضي كامل أو بجانب المحتوى
            _buildEditButton(context, profileData),
          ],
        );
      },
    );
  }

  Widget _buildBalanceItem({
    required IconData icon,

    required Color color,

    required String value,

    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: color.withValues(alpha: 0.2), width: 0.5),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, size: 12, color: color),

          const SizedBox(width: 5),

          Text(
            value,

            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),

          const SizedBox(width: 2),

          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildVipBadge(ThemeData theme, ColorScheme colorScheme) {
    return BlocBuilder<UserstateBloc, UserState>(
      builder: (context, state) {
        final isPremium = state.isVip;
        return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isPremium
                      ? [
                          const Color(0xFFD4AF37),
                          const Color(0xFFFFD700),
                          const Color(0xFFD4AF37),
                        ]
                      : [ColorsPalette.primaryColor, ColorsPalette.secondColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: isPremium
                        ? const Color(0xFFD4AF37).withValues(alpha: 0.4)
                        : Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isPremium) ...[
                    const Icon(
                      Icons.workspace_premium,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    isPremium ? "VIP MEMBER" : "UPGRADE | VIP",
                    style: theme.textTheme.labelSmall!.copyWith(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1.1,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            )
            // --- إضافة الأنيميشن هنا ---
            .animate(
              onPlay: (controller) => isPremium ? controller.repeat() : null,
            ) // تكرار اللمعة بشكل مستمر
            .shimmer(
              delay: Duration(seconds: 5),
              duration: Duration(seconds: isPremium ? 2 : 0),
              color: Colors.white.withValues(alpha: 0.5),
              colors: [
                Colors.white.withValues(alpha: 0.0),
                Colors.white.withValues(alpha: 0.6),
                Colors.white.withValues(alpha: 0.0),
              ],
              stops: const [0.1, 0.5, 0.9],
            );
      },
    );
  }

  Widget _buildEditButton(BuildContext context, dynamic profileData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Align(
        alignment: Alignment.centerRight,
        child: InkWell(
          onTap: () {
            context.push(
              AppScreensKeys.updateProfile,
              extra: {'data': profileData, 'bloc': context.read<ProfileBloc>()},
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.edit, size: 14, color: Colors.blueGrey),
                const SizedBox(width: 4),
                const Text(
                  "تعديل البروفايل",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


  //@override
  //Widget    build(BuildContext context) {
//     final colorScheme = theme.colorScheme;
//     final profileData = data.profile!;
//     return Column(
//       children: [
//         Stack(
//           alignment: Alignment.bottomCenter,
//           children: [
//             Container(
//                   height: 280,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(
//                         // تأكد إن الرابط كامل وصحيح
//                         EndPoint.images + profileData.avatar,
//                       ),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 )
//                 .animate()
//                 .fadeIn(duration: 600.ms)
//                 .scale(begin: const Offset(1.05, 1.05)),

//             // التدرج اللوني (Gradient)
//             Container(
//               height: 150,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.transparent,
//                     theme.scaffoldBackgroundColor.withValues(alpha: 0.5),
//                     theme.scaffoldBackgroundColor,
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 10),

//         // الاسم والعمر مع شارة التوثيق
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               profileData.name,
             
//             ),
//             Text(
//               ' , ${profileData.age}',
//               style: theme.textTheme.headlineSmall!.copyWith(
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(width: 5),
//             const Icon(Icons.verified, color: Colors.blue, size: 20),
//           ],
//         ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.location_on, size: 14, color: colorScheme.primary),

//             const SizedBox(width: 4),
//             Text(
//               '${data.profile?.city}, ${data.profile?.country}',
//               style: theme.textTheme.bodyMedium!.copyWith(
//                 color: Colors.grey[600],
//               ),
//             ),
//             Text(Functions.countryFlag(data.profile!.countryCode)),
//           ],
//         ),
//         const SizedBox(height: 6),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//           decoration: BoxDecoration(
//             color: colorScheme.secondary.withValues(alpha: 0.05),
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Text(
//             data.email,
//             style: theme.textTheme.bodySmall!.copyWith(
//               color: colorScheme.primary,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),

//         const SizedBox(height: 25),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.grey.withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 data.profile!.identifier, // المعرف القادم من السيرفر
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blueGrey,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               InkWell(
//                 onTap: () => DeviceServices.copyToClipboard(
//                   context,
//                   data.profile!.identifier,
//                 ),
//                 child: const Icon(
//                   Icons.copy_rounded,
//                   size: 18,
//                   color: Colors.blue,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         // قسم النبذة (Bio)
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'النبذة',
//                 style: theme.textTheme.titleMedium!.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 profileData.bio.isEmpty
//                     ? "لا يوجد نبذة شخصية حالياً"
//                     : profileData.bio,
//                 style: theme.textTheme.bodyMedium!.copyWith(
//                   color: ColorsPalette.secondaryTextColor,
//                   height: 1.5,
//                 ),
//               ),
//             ],
//           ),
//         ).animate().fadeIn(delay: 400.ms),

//         const SizedBox(height: 25),

//         // زر التعديل
//         ElevatedButton(
//           onPressed: () {
//             context.push(
//               AppScreensKeys.updateProfile,
//               extra: {'data': profileData, 'bloc': context.read<ProfileBloc>()},
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: colorScheme.primary,
//             padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//           child: Text(
//             'تعديل الملف الشخصي',
//             style: theme.textTheme.bodySmall!.copyWith(color: Colors.white),
//           ),
//         ),
//       ],
//     );
//   }

// }
