import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/global_context.dart';
import 'package:ta3arof/core/utils/logout_reason.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/l10n/app_localizations.dart';
import 'package:ta3arof/features/setting/bloc/setting_bloc.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/styles/theme.dart';
import 'package:ta3arof/shared/widgets/logout_dialog.dart';

class AppEntry extends StatelessWidget {
  final GoRouter router;
  const AppEntry({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          unauthenticated: (reason) {
            if (reason != AuthLogoutReason.manual) {
              WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                final navContent = sl<GlobalContext>().currentContext;
                String message = Functions.getArMessage(reason);
                if (message != '') {
                  Future.delayed(Duration.zero, () {
                    // ignore: use_build_context_synchronously
                    showLogoutDialog(navContent!, message);
                  });
                }
              });
            }
          },
          orElse: () => null,
        );
      },
      child: BlocBuilder<SettingBloc, SettingState>(
        buildWhen: (p, c) =>
            p.locale != c.locale || p.isDarkMode != c.isDarkMode,
        builder: (context, state) {
          return MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            locale: state.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            // theme: buildResponsiveTheme(context.appScale, lightTheme),
            theme: lightTheme,
            darkTheme: darkTheme,
            builder: (context, child) {
              final s = context.appScale;
              final currentTheme = Theme.of(context);
              return Theme(
                data: buildResponsiveTheme(s, currentTheme),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}

// class AppEntry extends StatelessWidget {
//   final GoRouter router;

//   const AppEntry({super.key, required this.router});

//   @override
//   Widget build(BuildContext context) {
//     // نستخدم BlocBuilder هنا فقط للاستماع لتغيرات الثيم واللغة
