part of 'userstate_bloc.dart';

abstract class UserEvent {}

// عند فتح التطبيق لقراءة المخزن محلياً
class LoadUserLocalData extends UserEvent {}

// لتحديث الحالة بعد تسجيل دخول ناجح أو شراء ميزة
class UpdateUserStats extends UserEvent {
  final UserState newUserState;
  UpdateUserStats(this.newUserState);
}

class GetuserData extends UserEvent {}
