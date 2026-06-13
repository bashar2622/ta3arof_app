import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/config/app_redirect.dart';
import 'package:ta3arof/core/config/auth_notifier.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart'; // لجلب sl
import 'package:ta3arof/core/utils/global_context.dart';
import 'package:ta3arof/data/models/profile_model.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/add_freind/presentation/bloc/usersearch_bloc.dart';
import 'package:ta3arof/features/add_freind/presentation/screen/qr_scanner.dart';
import 'package:ta3arof/features/auth/login/presentation/screens/login_screen.dart';
import 'package:ta3arof/features/auth/register/presentation/screens/register_screen.dart';
import 'package:ta3arof/features/auth/reset_password/presentation/screen/reset_password.dart';
import 'package:ta3arof/features/chat/domain/entity/chat_screen_entity.dart';
import 'package:ta3arof/features/chat/presentation/screen/chat_screen.dart';
import 'package:ta3arof/features/flow_mandatory_onboarding/presentation/screens/flow_mandatory_onboarding.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/main_screen/presentation/screen/main_screen.dart';
import 'package:ta3arof/features/notifiication/presentation/screen/notification.dart';
import 'package:ta3arof/features/notifiication/presentation/screen/request.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/features/profile/presentation/screen/blocked_users.dart';
import 'package:ta3arof/features/profile/presentation/screen/interests_update.dart';
import 'package:ta3arof/features/profile/presentation/screen/profile_update.dart';
import 'package:ta3arof/features/profile/presentation/screen/support_screen.dart';
import 'package:ta3arof/features/profile/presentation/widgets/who_i_liked_widget.dart';
import 'package:ta3arof/features/profile/presentation/widgets/who_liked_me.dart';
import 'package:ta3arof/features/setting/screens/setting.dart';
import 'package:ta3arof/features/splash_screen.dart';
import 'package:ta3arof/features/user_profile_view/presentation/screens/user_details.dart';
import 'package:ta3arof/features/profile/presentation/widgets/my_visited_screen.dart';
import 'package:ta3arof/features/profile/presentation/widgets/profile_visitors.dart';

GoRouter initRouter() {
  final authBloc = sl<AuthBloc>(); // جلب الـ Bloc من الـ sl مباشرة

  return GoRouter(
    navigatorKey: sl<GlobalContext>().navigatorKey,
    // ابدأ من الـ MainScreen، والـ Redirect هو من سيقرر إذا كان سيحوله للـ Login
    initialLocation: AppScreensKeys.splash,

    // ربط الراوتر بـ "نبضات" الـ Bloc
    refreshListenable: AuthNotifier(authBloc.stream),

    redirect: (context, state) => AuthRedirect.handleRedirect(state, authBloc),

    routes: [
      GoRoute(
        path: AppScreensKeys.splash,
        name: AppScreensKeys.splash,
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.whoILiked,
        name: AppScreensKeys.whoILiked,
        builder: (context, state) => WhoILikedScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.whoLikedme,
        name: AppScreensKeys.whoLikedme,
        builder: (context, state) => WhoLikedMeScreen(isUserPremium: false),
      ),
      GoRoute(
        path: AppScreensKeys.whoIVisite,
        name: AppScreensKeys.whoIVisite,
        builder: (context, state) => IVisitedScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.whoVisitedMe,
        name: AppScreensKeys.whoVisitedMe,
        builder: (context, state) => ProfileVisitorsScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.updateIntersts,
        name: AppScreensKeys.updateIntersts,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final bloc = data['bloc'] as ProfileBloc;
          final interests = data['data'] as List<InterestModel>;
          return InterestsUpdate(bloc: bloc, interests: interests);
        },
      ),
      GoRoute(
        path: AppScreensKeys.loginScreen,
        name: AppScreensKeys.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.updateProfile,
        name: AppScreensKeys.updateProfile,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final profileData = data['data'] as ProfileModel;
          final bloc = data['bloc'] as ProfileBloc;
          return ProfileUpdateScreen(data: profileData, bloc: bloc);
        },
      ),
      GoRoute(
        path: AppScreensKeys.signUpScreen,
        name: AppScreensKeys.signUpScreen,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.request,
        name: AppScreensKeys.request,
        builder: (context, state) => const Request(),
      ),

      GoRoute(
        path: AppScreensKeys.notification,
        name: AppScreensKeys.notification,
        builder: (context, state) => const Notifications(),
      ),
      GoRoute(
        path: AppScreensKeys.chatScreen,
        name: AppScreensKeys.chatScreen,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final dataa = data['data'] as ChatScreenEntity;
          return ChatRoomScreen(data: dataa);
        },
      ),
      GoRoute(
        path: AppScreensKeys.mainScreen,
        name: AppScreensKeys.mainScreen,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.setting,
        name: AppScreensKeys.setting,
        builder: (context, state) => const Setting(),
      ),
      GoRoute(
        path: AppScreensKeys.helpSupportScreen,
        name: AppScreensKeys.helpSupportScreen,
        builder: (context, state) => const HelpSupportScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.blockedUser,
        name: AppScreensKeys.blockedUser,
        builder: (context, state) => const BlockedUsersScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.flowMandatoryOnboarding,
        name: AppScreensKeys.flowMandatoryOnboarding,
        builder: (context, state) {
          final step = authBloc.state.maybeWhen(
            authenticated: (profileStep, plan) => profileStep,
            orElse: () => 0,
          );
          return FlowMandatoryOnboarding(startingIndex: step);
        },
      ),
      GoRoute(
        path: AppScreensKeys.userProfileView,
        name: AppScreensKeys.userProfileView,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final userDetailsModel = data['UserDetailsModel'];
          return UserProfileView(userDetailsModel: userDetailsModel);
        },
      ),
      GoRoute(
        path: AppScreensKeys.resetPasswordScreen,
        name: AppScreensKeys.resetPasswordScreen,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppScreensKeys.qRScannerScreen,
        name: AppScreensKeys.qRScannerScreen,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final bloc = data['bloc'] as UserSearchBloc;
          return BlocProvider.value(value: bloc, child: QRScannerScreen());
        },
      ),
    ],
  );
}
