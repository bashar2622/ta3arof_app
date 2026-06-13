import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';
import 'package:ta3arof/features/notifiication/domain/use_case/fetch_notification_usecase.dart';
import 'package:ta3arof/features/notifiication/domain/use_case/storage_notification_in_cache_usecase.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final FetchNotificationUsecase fetchNotificationUsecase;

  NotificationBloc({required this.fetchNotificationUsecase})
    : super(const NotificationState()) {
    /// 🔹 FIRST LOAD
    on<FetchNotification>((event, emit) async {
      emit(state.copyWith(status: NotificationStatus.loading));

      final result = await fetchNotificationUsecase.getNotifi(page: 1);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              status: NotificationStatus.failure,
              error: l.message,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              status: NotificationStatus.success,
              data: r.notifications,
              currentPage: r.currentPage,
              lastPage: r.lastPage,
              hasReachedEnd: r.currentPage >= r.lastPage,
            ),
          );
        },
      );
    });

    /// 🔹 LOAD MORE (pagination)
    on<LoadMoreNotifications>((event, emit) async {
      /// 🔥 أهم شرط
      if (state.hasReachedEnd ||
          state.status == NotificationStatus.loadingMore ||
          state.status == NotificationStatus.loading) {
        return;
      }

      final nextPage = state.currentPage + 1;

      /// 🔥 لا تعمل request إذا انتهينا
      if (nextPage > state.lastPage) {
        emit(state.copyWith(hasReachedEnd: true));
        return;
      }

      /// 🔥 حافظ على البيانات + show loader صغير
      emit(state.copyWith(status: NotificationStatus.loadingMore));

      final result = await fetchNotificationUsecase.getNotifi(page: nextPage);

      result.fold(
        (l) {
          /// ❗ لا تمسح البيانات
          emit(state.copyWith(status: NotificationStatus.success));
        },
        (r) {
          emit(
            state.copyWith(
              status: NotificationStatus.success,
              data: [...state.data, ...r.notifications], // 🔥 append
              currentPage: r.currentPage,
              lastPage: r.lastPage,
              hasReachedEnd: r.currentPage >= r.lastPage,
            ),
          );
        },
      );
    });
  }
}
