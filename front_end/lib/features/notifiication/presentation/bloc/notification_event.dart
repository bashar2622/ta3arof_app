part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class FetchNotification extends NotificationEvent {}

class LoadMoreNotifications extends NotificationEvent {
  final String nexPage;
  const LoadMoreNotifications({required this.nexPage});
}
