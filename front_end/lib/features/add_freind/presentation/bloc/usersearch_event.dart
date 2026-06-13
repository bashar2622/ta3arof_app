part of 'usersearch_bloc.dart';

abstract class UserSearchEvent extends Equatable {
  const UserSearchEvent();

  @override
  List<Object> get props => [];
}

class ExecuteSearch extends UserSearchEvent {
  final String query; // يمكن أن يكون QR Code أو نص بحث
  const ExecuteSearch(this.query);
}
