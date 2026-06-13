import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/features/home/presentation/screen/bloc/home_bloc.dart';
import 'package:ta3arof/features/home/presentation/widgets/all_user.dart';
import 'package:ta3arof/features/home/presentation/widgets/all_user_shimmer.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';

class AllUser extends StatefulWidget {
  const AllUser({super.key});

  @override
  State<AllUser> createState() => _AllUserListState();
}

class _AllUserListState extends State<AllUser> {
  bool profileDiscovery = true;
  bool showGender = true;
  bool showDistance = true;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(HomeGetDataEvent(isRefresh: false));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: ResponsiveScreen(
        builder: (context, deviceInfo) => BlocConsumer<HomeBloc, HomeState>(
          // buildWhen: (previous, current) =>
          //     previous.allUsersStatus != current.allUsersStatus ||
          //     previous.allUsers != current.allUsers,
          listener: (context, state) {
            if (state.isNoInternet == true) {
              AppAlerts.showToast(context, 'يرجى التحقق من الاتصال بالانترنت');
            }
          },
          builder: (context, state) {
            final status = state.allUsersStatus;
            final users = state.allUsers;
            final message = state.allUsersErrorMessage;
            final isNoInternet = state.isNoInternet;

            if (status == RequestStatus.loading) {
              return AllUserShimmer(theme: theme, deviceInfo: deviceInfo);
            }
            if (state.isNoInternet == true) {
              return AppEmptyState(
                title: "لا يوجد اتصال",
                message: message ?? "حاول لاحقاً",
                icon: Icons.wifi_off,
                iconColor: Colors.blueGrey,

                buttonText: "إعادة المحاولة",
                onAction: () {
                  context.read<HomeBloc>().add(const HomeGetDataEvent());
                },
              );
            }
            if (status == RequestStatus.failure) {
              return AppEmptyState(
                title: isNoInternet ? "لا يوجد اتصال" : "حدث خطأ",
                message: message ?? "حاول لاحقاً",
                icon: isNoInternet ? Icons.wifi_off : Icons.error_outline,
                iconColor: isNoInternet ? Colors.blueGrey : Colors.orange,

                buttonText: "إعادة المحاولة",
                onAction: () {
                  context.read<HomeBloc>().add(const HomeGetDataEvent());
                },
              );
            }
            if (status == RequestStatus.success) {
              if (users == null || users.data.isEmpty) {
                return AppEmptyState(
                  title: "المكان هادئ هنا!",
                  message:
                      "لا يوجد أعضاء جدد حالياً، ما رأيك بتغيير فلاتر البحث؟",
                  icon: Icons.people_outline_rounded,
                  buttonText: "تحديث",
                  onAction: () =>
                      context.read<HomeBloc>().add(const HomeGetDataEvent()),
                );
              }
              return AllUserBody(
                theme: theme,
                deviceInfo: deviceInfo,
                data: users,
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
