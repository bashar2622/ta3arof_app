import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart'; // تأكد من المسار الصحيح
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/ad_mobile_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';
import 'package:ta3arof/features/offers/presentation/state_managment/offers_bloc.dart';
import 'package:ta3arof/features/profile/presentation/widgets/coin_fly_animation.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
import 'package:ta3arof/shared/widgets/shared/timer_widget.dart';
import 'package:timeago/timeago.dart' as timeago;
// استورد ملف الألوان الخاص بك هنا
// import 'package:your_path/colors_palette.dart';

class OfferOverlay extends StatelessWidget {
  final List<Offer> offers;
  final bool showTitle;
  final GlobalKey walletKey;

  const OfferOverlay({
    super.key,
    required this.offers,
    this.showTitle = true,
    required this.walletKey,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      // استخدام اللون الأساسي للتطبيق مع شفافية عالية للخلفية المنبثقة
      color: Colors.white.withValues(alpha: 0.1),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            // استخدام اللون الأساسي (الأزرق الداكن جداً) كخلفية للنافذة بدلاً من الأسود
            color: ColorsPalette.primaryColor,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: ColorsPalette.secondColor.withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: offers.isEmpty
              ? SizedBox.shrink()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --- Header Section ---
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.close, color: Colors.transparent),
                          const Text(
                            "العروض",
                            style: TextStyle(
                              color: ColorsPalette
                                  .whaiteColor, // استخدام الأبيض من باليتك
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          showTitle == false
                              ? const Icon(
                                  Icons.close,
                                  color: Colors.transparent,
                                )
                              : IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(
                                    Icons.close,
                                    color: ColorsPalette.whaiteColor,
                                  ),
                                ),
                        ],
                      ),
                    ),

                    // --- Sub-Header (استخدام الـ Second Color هنا لربط التصميم) ---
                    if (showTitle == true) ...[
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 15,
                        ),
                        decoration: BoxDecoration(
                          color: ColorsPalette.secondColor.withValues(
                            alpha: 0.15,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  color: ColorsPalette.accentColor,
                                  size: 18,
                                ),
                                const SizedBox(width: 5),

                                TimerWidget(bonusEndsAt: offers[0].endAt),
                              ],
                            ),
                            const Text(
                              "عرض خاص!",
                              style: TextStyle(
                                color: ColorsPalette.accentColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
                    // --- Grid of Offers ---
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 0, 15, 25),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: offers
                                .map(
                                  (offer) => Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      child: _buildOfferCard(offer, walletKey),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        if (showTitle == false)
                          Positioned(
                            top: 5,
                            right: 5,
                            child: TimerWidget(bonusEndsAt: offers[0].endAt),
                          ),
                      ],
                    ),
                  ],
                ),
        ).animate().scale(duration: 400.ms, curve: Curves.bounceInOut),
      ),
    );
  }

  Widget _buildOfferCard(Offer offer, GlobalKey walletKey) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        // تدرج لوني يعتمد على الـ Second Color بدلاً من الأبيض الصريح
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ColorsPalette.secondColor.withValues(alpha: 0.2),
            ColorsPalette.primaryColor.withValues(alpha: 0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: ColorsPalette.whaiteColor.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: Center(child: Text("🎁", style: TextStyle(fontSize: 40))),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                // استخدام ألوان النجاح والتحذير من باليتك
                gradient: _getButtonGradient(offer.type),
              ),
              child: Center(
                child: BuildButtonContent(offer: offer, walletKey: walletKey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  LinearGradient _getButtonGradient(String type) {
    if (type == 'video_reward') {
      return const LinearGradient(
        colors: [ColorsPalette.warningColor, Color(0xfff57f17)],
      );
    }
    return const LinearGradient(
      colors: [ColorsPalette.successColor, Color(0xff388E3C)],
    );
  }
}

class BuildButtonContent extends StatelessWidget {
  final Offer offer;
  final GlobalKey walletKey;
  const BuildButtonContent({
    super.key,
    required this.offer,
    required this.walletKey,
  });

  @override
  Widget build(BuildContext context) {
    bool isVideo = offer.type == 'video_reward';

    return BlocListener<OffersBloc, OffersState>(
      listener: (context, state) {
        if (state.claimOfferStatus == ClaimOfferStatus.loading) {
          LoadingDialog.show(context);
        }
        if (state.claimOfferStatus == ClaimOfferStatus.success) {
          LoadingDialog.hide(context);
          AppAlerts.showNotifyOverlay(context, 'تم منح العرض بنجاح');
          context.read<UserstateBloc>().add(GetuserData());
        } else if (state.claimOfferStatus == ClaimOfferStatus.failure) {
          LoadingDialog.hide(context);
          AppAlerts.showMyToast(
            context,
            state.failure ?? 'حدث خطا يرجى المحاولة',
            true,
          );
        }
      },
      child: InkWell(
        onTap: () {
          AdMobileService.showInterstitialAd(
            context: context,
            onComplete: () {
              CoinFlyAnimation.start(context, targetKey: walletKey);
              // context.read<OffersBloc>().add(ClaimOfferEvent(id: offer.id));
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isVideo ? '' : "${offer.price ?? offer.value}",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              isVideo ? Icons.videocam : FontAwesomeIcons.coins,
              color: isVideo ? Colors.white : ColorsPalette.accentColor,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
