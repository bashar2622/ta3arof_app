import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/config/routes.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/features/app_entry.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/network/network_cubit.dart';
import 'package:ta3arof/features/offers/presentation/state_managment/offers_bloc.dart';
import 'package:ta3arof/features/setting/bloc/setting_bloc.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';
import 'package:ta3arof/features/streak_system/presentation/bloc/streak_bloc.dart';
import 'package:ta3arof/features/user_daily_task_notify/user_daily_task_notify_bloc.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';

// class BoostrapApp extends StatelessWidget {
//   const BoostrapApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => sl<AuthBloc>()..add(const AuthEvent.initApp()),
//         ),
//         BlocProvider(create: (context) => sl<NetworkCubit>()),
//         BlocProvider(create: (context) => sl<SettingBloc>()),
//       ],
//       child: BlocConsumer<AuthBloc, AuthState>(
//         listener: (context, state) {
//           state.maybeWhen(
//             initial: null,
//             loading: null,
//             orElse: () => FlutterNativeSplash.remove(),
//             unauthenticated: (reason) {
// if (reason != AuthLogoutReason.manual) {
//   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//     final navContent = sl<GlobalContext>().currentContext;
//     String message = Functions.getArMessage(reason);
//     if (message != '') {
//       Future.delayed(Duration.zero, () {
//         // ignore: use_build_context_synchronously
//         showLogoutDialog(navContent!, message);
//       });
//     }
//   });
// }
//               FlutterNativeSplash.remove();
//             },
//           );
//         },
//         builder: (context, state) {
//           return state.maybeWhen(
//             initial: () => SizedBox.shrink(),
//             orElse: () => AppEntry(router: initRouter()),
//           );
//         },
//       ),
//     );
//   }
// }

class BoostrapApp extends StatelessWidget {
  const BoostrapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<AuthBloc>()..add(const AuthEvent.initApp()),
        ),
        BlocProvider(create: (context) => sl<NetworkCubit>()),
        BlocProvider(create: (context) => sl<SettingBloc>()),
        BlocProvider(create: (context) => sl<StreakBloc>()),
        BlocProvider(
          create: (context) => sl<OffersBloc>()..add(GetOffersEvent()),
        ),
        BlocProvider(
          create: (context) =>
              sl<UserDailyTaskNotifyBloc>()
                ..add(CheckUserDailyNotifyIsAvailable()),
        ),

        BlocProvider(
          create: (context) => sl<StoreBloc>()..add(GetStoreDataEvent()),
        ),
        BlocProvider(
          create: (context) => sl<UserstateBloc>()..add(LoadUserLocalData()),
        ),
      ],

      // لم نعد بحاجة لـ BlocConsumer هنا لتبديل الشاشات
      // الـ AppEntry سيعمل فوراً والـ Router سيعرض الـ Splash كمسار ابتدائي
      child: AppEntry(router: initRouter()),
    );
  }
}
