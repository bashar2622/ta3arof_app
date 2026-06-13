import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/services/socket_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/responsive/device_info.dart';
import 'package:ta3arof/data/models/achievement_badge_model.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';
import 'package:ta3arof/features/home/presentation/screen/bloc/home_bloc.dart';
import 'package:ta3arof/features/home/presentation/widgets/badges.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:ta3arof/core/services/ad_mobile_service.dart';

class AllUserBody extends StatelessWidget {
  final ThemeData theme;
  final DeviceInfo deviceInfo;
  final HomeModel data;
  const AllUserBody({
    super.key,
    required this.theme,
    required this.deviceInfo,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(HomeGetDataEvent(isRefresh: false));
      },
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: data.data.length,
              separatorBuilder: (context, index) => SizedBox(height: 0),
              itemBuilder: (context, index) {
                final user = data.data[index];
                final List<InterestModel> interests =
                    data.data[index].interests.length > 3
                    ? data.data[index].interests.sublist(0, 3)
                    : data.data[index].interests;
                final profile = data.data[index].profile!;
                bool isPremium = user.profile!.isVip;
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: InkWell(
                    onTap: () {
                      AdMobileService.showInterstitialAd(
                        context: context,
                        onComplete: () {
                          context.push(
                            AppScreensKeys.userProfileView,
                            extra: {'UserDetailsModel': data.data[index]},
                          );
                        },
                      );
                    },
                    child: Row(
                      children: [
                        ValueListenableBuilder<Map<int, Map<String, dynamic>>>(
                          valueListenable: LaravelEchoService().usersStatus,
                          builder: (context, statusMap, child) {
                            // 1. التحقق الآمن من userData
                            final userData = (index < data.data.length)
                                ? data.data[index]
                                : null;

                            if (userData == null) {
                              return const SizedBox.shrink();
                            }

                            // 2. استخراج بيانات المستخدم
                            final int userId = userData.id;
                            final userStatus =
                                statusMap[userId]; // قد يكون null إذا كان أوفلاين وغير موجود في الماب

                            // 3. تحديد الحالة بناءً على السوكيت أو قاعدة البيانات
                            final bool isOnline =
                                userStatus?['isOnline'] ?? false;

                            // الأولوية للسوكيت (نشط الآن) أو عرض "آخر ظهور" من الـ API
                            final String displayStatus = isOnline
                                ? "نشط الآن"
                                : (userData.lastSeen != null
                                      ? Functions.formatLastSeen(
                                          userData.lastSeen,
                                          serverTime: data.serverTime,
                                        )
                                      : "غير متصل");

                            return BlocBuilder<UserstateBloc, UserState>(
                              builder: (context, state) => Column(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        width: deviceInfo.screenWidth * 0.15,
                                        height: deviceInfo.screenWidth * 0.15,
                                        padding: const EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            if (profile.isBoosted)
                                              BoxShadow(
                                                color: Colors.purpleAccent
                                                    .withValues(
                                                      alpha: 0.6,
                                                    ), // لون مميز للـ Boost مثل البنفسجي أو البرق
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                              ),
                                          ],
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isOnline
                                                ? Colors.green
                                                : Colors.grey.shade300,
                                            width: 0.5,
                                          ),
                                          // Add conditional decoration for VIP users
                                          color: profile.isBoosted
                                              ? ColorsPalette.boostedColor
                                              : (profile.isVip
                                                    ? ColorsPalette.vip
                                                    : ColorsPalette
                                                          .backgroundColor),
                                        ),
                                        child: ClipOval(
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                '${EndPoint.images}${userData.profile?.avatar ?? ''}',
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                const CircularProgressIndicator(
                                                  strokeWidth: 1,
                                                ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.person),
                                          ),
                                        ),
                                      ),
                                      // علم الدولة
                                      Positioned(
                                        bottom: 2,
                                        right: 2,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                          ),
                                          child: Text(
                                            Functions.countryFlag(
                                              userData.profile?.countryCode ??
                                                  'SY',
                                            ),
                                            style: const TextStyle(
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(
                                    width: deviceInfo.screenWidth * 0.18,
                                    child: Text(
                                      displayStatus,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelSmall!
                                          .copyWith(
                                            fontWeight: isOnline
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: isOnline
                                                ? Colors.green
                                                : Colors.grey.shade600,
                                            fontSize: 10,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (user
                                      .profile!
                                      .isVip) // Check if the user is VIP
                                    Icon(
                                      Icons.workspace_premium, // VIP badge icon
                                      color: ColorsPalette.vip,
                                    ),
                                  ...List.generate(
                                    data.data[index].badges.length,
                                    (badgeIndex) {
                                      BadgeEntity badge =
                                          BadgeService.getBadgeDetails(
                                            data
                                                .data[index]
                                                .badges[badgeIndex]
                                                .name,
                                          );
                                      return VisibilityAnimatedBadge(
                                        child: Icon(
                                          badge.icon,
                                          color: badge.color,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                              profile.name,
                                              style: theme
                                                  .textTheme
                                                  .headlineSmall
                                                  ?.copyWith(
                                                    decorationStyle:
                                                        TextDecorationStyle
                                                            .wavy,
                                                    fontStyle:
                                                        user.profile!.isVip
                                                        ? FontStyle.italic
                                                        : FontStyle.normal,
                                                    color: user.profile!.isVip
                                                        ? ColorsPalette.vip
                                                        : Colors
                                                              .black, // Gold color for VIP
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            )
                                            .animate(
                                              onPlay: (controller) => isPremium
                                                  ? controller.repeat()
                                                  : null,
                                            ) // تكرار اللمعة بشكل مستمر
                                            .shimmer(
                                              duration: Duration(
                                                seconds: isPremium ? 2 : 0,
                                              ),
                                              color: Colors.white.withValues(
                                                alpha: 0.5,
                                              ),
                                              colors: [
                                                Colors.white.withValues(
                                                  alpha: 0.0,
                                                ),
                                                Colors.white.withValues(
                                                  alpha: 0.6,
                                                ),
                                                Colors.white.withValues(
                                                  alpha: 0.0,
                                                ),
                                              ],
                                              stops: const [0.1, 0.5, 0.9],
                                            ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    alignment: Alignment.topCenter,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.secondary,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        sl<SyncService>().addTask(
                                          data.data[index].id.toString(),
                                          '${EndPoint.likeUser}${data.data[index].id}',
                                          'POST',
                                          {},
                                        );
                                      },
                                      child: Center(
                                        child: Icon(
                                          size: 24,
                                          Icons.waving_hand_rounded,
                                          color: theme.cardColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,

                                // index == 1
                                'تم الانضمام  ${Functions.getJoiningDuration(profile.userJoiniggAt, data.serverTime)}',
                                // : profile.bio,
                                style: theme.textTheme.labelSmall?.copyWith(),
                              ),
                              Wrap(
                                direction: Axis.horizontal,
                                children: interests.map((e) {
                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 4,
                                    ),
                                    margin: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: theme.cardColor,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Text(
                                      e.name,
                                      style: theme.textTheme.labelSmall!
                                          .copyWith(
                                            color: theme
                                                .textTheme
                                                .labelSmall!
                                                .color,
                                          ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
