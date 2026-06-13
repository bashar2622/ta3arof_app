part of 'notification_bloc.dart';

enum NotificationStatus { initial, loading, success, failure, loadingMore }

class NotificationState extends Equatable {
  final List<NotificationModel> data;
  final bool hasReachedEnd;
  final int currentPage;
  final int lastPage;
  final String error;
  final NotificationStatus status;

  const NotificationState({
    this.data = const [],
    this.hasReachedEnd = false,
    this.lastPage = 1,
    this.error = '',
    this.currentPage = 1,
    this.status = NotificationStatus.initial,
  });

  NotificationState copyWith({
    List<NotificationModel>? data,
    bool? hasReachedEnd,
    int? currentPage,
    String? error,
    NotificationStatus? status,
    int? lastPage,
  }) {
    return NotificationState(
      error: error ?? this.error,
      lastPage: lastPage ?? this.lastPage,
      data: data ?? this.data,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      currentPage: currentPage ?? this.currentPage,
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [data, hasReachedEnd, currentPage, status];
}
