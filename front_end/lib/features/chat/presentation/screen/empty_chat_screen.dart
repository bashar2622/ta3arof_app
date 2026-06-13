import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/features/add_freind/presentation/screen/add_friends_screen.dart';
import 'package:ta3arof/features/chat/domain/entity/chat_screen_entity.dart';
import 'package:ta3arof/features/chat/presentation/bloc/user_chats/bloc/userchats_bloc.dart';
import 'package:ta3arof/features/chat/presentation/widgets/empty_chat_list.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:ta3arof/shared/widgets/cutom_empty_data.dart';
import 'package:timeago/timeago.dart' as timeago;

class EmptyChatScreen extends StatelessWidget {
  const EmptyChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<UserchatsBloc>()..add(FetchMyChatsEvent()),
        ),
      ],
      child: ChatScreenBody(),
    );
  }
}

class ChatScreenBody extends StatefulWidget {
  const ChatScreenBody({super.key});

  @override
  State<ChatScreenBody> createState() => _ChatScreenBodyState();
}

class _ChatScreenBodyState extends State<ChatScreenBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 0,
        actions: [
          FittedBox(
            child:
                BlocBuilder<UserstateBloc, UserState>(
                      builder: (context, state) {
                        bool isPremium = state.isVip;
                        return Badge(
                          // استخدم logic حقيقي هنا، مثلاً يظهر فقط إذا لم يكن VIP
                          isLabelVisible: !isPremium,
                          label: const Text(
                            'ترقية',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          offset: const Offset(
                            8,
                            -8,
                          ), // تقليل الإزاحة قليلاً ليتناسب مع الحواف الدائرية
                          backgroundColor: Colors.redAccent,
                          child: InkWell(
                            onTap: () {
                              // انتقل لصفحة الدفع
                            },
                            borderRadius: BorderRadius.circular(
                              20,
                            ), // لضمان أن تأثير الضغطة دائري
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                // التدرج الذهبي الفخم
                                gradient: LinearGradient(
                                  colors: isPremium
                                      ? [
                                          const Color(0xFFB8860B),
                                          const Color(0xFFD4AF37),
                                          const Color(0xFFFFD700),
                                        ]
                                      : [
                                          const Color(0xFF2C3E50),
                                          const Color(0xFF000000),
                                        ], // أسود ملكي إذا لم يكن مشترك
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(
                                  20,
                                ), // حواف Capsule مريحة للعين
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        (isPremium
                                                ? const Color(0xFFD4AF37)
                                                : Colors.black)
                                            .withValues(alpha: 0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isPremium
                                        ? Icons.workspace_premium
                                        : Icons.stars_rounded,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "عضوية VIP",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 11,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shimmer(duration: 3.seconds, color: Colors.white24),
          ),
          Spacer(),
          IconButton(
            icon: Icon(
              Icons.add_circle_outline,
              color: ColorsPalette.secondaryTextColor,
            ),
            onPressed: () => showModalBottomSheet(
              context: context,
              useSafeArea: true,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return AddFriendScreen();
              },
            ),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
      body: ResponsiveScreen(
        builder: (context, deviceInfo) {
          return SafeArea(
            child: BlocBuilder<UserchatsBloc, UserchatsState>(
              builder: (context, state) {
                if (state is MychatsLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is MychatsLoaded) {
                  if (state.chats.isEmpty) {
                    return EmptyChatList();
                  }

                  return ListView.separated(
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: double.infinity,
                        height: deviceInfo.screenWidth / 5,
                        child: GestureDetector(
                          onTap: () {
                            context.push(
                              AppScreensKeys.chatScreen,
                              extra: {
                                'data': ChatScreenEntity(
                                  id: state.chats[index].actor!.id,
                                  name: state.chats[index].actor!.name!,
                                  avatar: state.chats[index].actor!.avatar!,
                                ),
                              },
                            );
                          },
                          child: ListTile(
                            trailing: Text(
                              timeago.format(
                                DateTime.parse(
                                  state.chats[index].lastActivityAt,
                                ),
                              ),
                            ),
                            leading: Container(
                              width: 50, // حدد عرضاً ثابتاً لتناسب الـ ListTile
                              height: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  25,
                                ), // نصف القطر يجعلها دائرية
                                child: CachedNetworkImage(
                                  imageUrl:
                                      '${EndPoint.images}${state.chats[index].actor!.avatar}',
                                  fit: BoxFit
                                      .cover, // مهم جداً لملء الدائرة بالكامل
                                  placeholder: (context, url) =>
                                      const CircularProgressIndicator(),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.person),
                                ),
                              ),
                            ),
                            title: Text(state.chats[index].actor!.name!),
                            subtitle: Text(state.chats[index].lastMessageId),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider();
                    },
                    itemCount: state.chats.length,
                  );
                  // return
                } else if (state is MychatsError) {
                  return CustomEmptyData(title: state.message);
                }
                return SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}

/**
 * look i use this  in chatscreen ->      FittedBox(
            child: Badge(
              isLabelVisible: 1 == 2 ? true : false,
              // تنسيق نص "ترقية" ليكون صغيراً وواضحاً
              label: const Text(
                'ترقية',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              // الإزاحة: (Y: -15 لرفعه للأعلى، X: 15 لتحريكه لليمين قليلاً)
              offset: const Offset(12, -14),
              backgroundColor:
                  Colors.redAccent, // لون ملفت للنظر للتنبيه بالترقية
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),

              child: InkWell(
                onTap: () {},

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    // تدرج لوني فخم يوحي بالتميز
                    gradient: const LinearGradient(
                      colors: [Colors.deepPurple, Colors.blueAccent],
                      //  colors: [
                      //   ColorsPalette.primaryColor,
                      //   ColorsPalette.secondColor,
                      // ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.4),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Text(
                    "عضوية VIP",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ),
      
         -> and show this in profile screen to show user if VIP or not ->
  Widget _buildVipBadge(
    ThemeData theme,
    ColorScheme colorScheme,
    bool isPremium,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        // تدرج لوني فخم (Luxury Gradient) يجمع بين البنفسجي الغامق والذهبي
        gradient: LinearGradient(
          colors: [
            ColorsPalette.primaryColor, // Deep Purple
            ColorsPalette.secondColor, // Metallic Gold
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          !isPremium
              ? Row(
                  children: [
                    Text(
                      "Upgrade",
                      style: theme.textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic, // جعل الخط مائلاً كما طلبت
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 10,
                      width: 1,
                      color: Colors.white54, // فاصل عمودي بسيط
                    ),
                  ],
                )
              : SizedBox.shrink(),
          Text(
            "VIP",
            style: theme.textTheme.bodySmall!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold, // وزن أثقل للكلمة لتمييزها
              letterSpacing: 0.5,
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 4),
          if (!isPremium)
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 10,
              color: Colors.white,
            ),
        ],
      ),
    );
  }

 -> what do you think about them and what color should use which group -. colors: [Colors.deepPurple, Colors.blueAccent], 
                      //  colors: [
                      //   ColorsPalette.primaryColor,
                      //   ColorsPalette.secondColor,
                      // ],
 */
